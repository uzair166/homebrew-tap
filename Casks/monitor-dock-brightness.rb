cask "monitor-dock-brightness" do
  version "0.1.0"
  sha256 "db209b5fd96a162f1f2a2ae497b68b8cc0bf5e2a9aa15bcb715333f7a98a0ac5"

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
