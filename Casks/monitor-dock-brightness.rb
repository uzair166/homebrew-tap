cask "monitor-dock-brightness" do
  version "0.3.0"
  sha256 "91869563e2f80d5ac6f4090ad88ea00e8ed79772730ca659e9905aa6a029f597"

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
