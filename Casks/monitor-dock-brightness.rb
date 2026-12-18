cask "monitor-dock-brightness" do
  version "0.3.2"
  sha256 "95b5a3e0953cbbb850396fdf1c51c9788beb124831d4f6626f91bbffa420aff5"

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
