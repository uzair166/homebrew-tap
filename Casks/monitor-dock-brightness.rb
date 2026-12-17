cask "monitor-dock-brightness" do
  version "0.2.0"
  sha256 "05755803ac04070c2753e6658edb58e913accd898a7877d2d09bcc121489aa4c"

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
