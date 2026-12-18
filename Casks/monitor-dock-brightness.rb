cask "monitor-dock-brightness" do
  version "0.3.1"
  sha256 "06c96a16eeb0e19a30753c9820087651cb5b34bf2fca9c036bb5b43bcb6ec99d"

  url "https://github.com/uzair166/monitor-dock-brightness/releases/download/v#{version}/MonitorDockBrightness-#{version}.zip"
  name "Monitor Dock Brightness"
  desc "Control external monitor brightness, even through USB-C docks and hubs"
  homepage "https://github.com/uzair166/monitor-dock-brightness"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Monitor Dock Brightness.app"
  binary "#{appdir}/Monitor Dock Brightness.app/Contents/MacOS/monitor-dock-brightness"

  uninstall quit: "io.github.uzair166.MonitorDockBrightness"

  zap trash: "~/Library/Preferences/io.github.uzair166.MonitorDockBrightness.plist"
end
