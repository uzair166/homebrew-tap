#!/usr/bin/env python3
"""Check a parsed cask's uninstall boundary without deleting user data. Usage: check-cask.py <tap/cask>"""
import json
import subprocess
import sys

EXPECTED = {
    'limitwen': {
        'quit': 'app.limitwen.mac',
        'trash': {'~/Library/Application Support/Limitwen', '~/Library/Preferences/app.limitwen.mac.plist'},
    },
    'monitor-dock-brightness': {
        'quit': 'io.github.uzair166.MonitorDockBrightness',
        'trash': {'~/Library/Preferences/io.github.uzair166.MonitorDockBrightness.plist'},
    },
}

full_name = sys.argv[1]
expected = EXPECTED[full_name.split('/')[-1]]
cask = json.loads(subprocess.check_output(['brew', 'info', '--json=v2', '--cask', full_name], text=True))['casks'][0]
artifacts = cask['artifacts']
zap = [entry for artifact in artifacts for entry in artifact.get('zap', [])]
assert len(zap) == 1, 'Complete cleanup must be explicitly defined'
assert set(zap[0]) == {'trash'}, 'Cleanup must use recoverable Trash, not deletion scripts'
trash = zap[0]['trash']
assert set([trash] if isinstance(trash, str) else trash) == expected['trash'], 'Cleanup must stay limited to app-owned data'
uninstall = [entry for artifact in artifacts for entry in artifact.get('uninstall', [])]
assert uninstall == [{'quit': expected['quit']}], 'Normal uninstall must preserve preferences'
print(f'PASS {full_name}: normal uninstall preserves data; zap targets only app-owned data')
