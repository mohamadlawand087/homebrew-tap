cask "mac-monitor" do
  version "0.1.0"
  sha256 "16cfa51e1cb63b5892312d4cb18665689e02e941351b4b7e0cd8d876b6ebdf61"

  url "https://github.com/mohamadlawand087/mac-monitor/releases/download/v#{version}/MacMonitor-#{version}.zip"
  name "Mac Monitor"
  desc "Menu bar battery and background-process monitor"
  homepage "https://github.com/mohamadlawand087/mac-monitor"

  auto_updates false
  depends_on macos: ">= :sonoma"

  app "MacMonitor.app"

  uninstall quit:       "com.macmonitor.app",
            login_item: "MacMonitor"

  zap trash: [
    "~/Library/Application Support/MacMonitor",
    "~/Library/Preferences/com.macmonitor.app.plist",
    "~/Library/Saved Application State/com.macmonitor.app.savedState",
  ]

  caveats <<~EOS
    On first launch Mac Monitor silently records a baseline of the programs
    running now, the apps in /Applications and ~/Applications, the Homebrew
    command-line tools, and the startup items (launch agents, launch daemons
    and login items) already on this Mac. Only what appears afterwards is
    reported.

    Allow notifications for Mac Monitor when macOS asks (or later in System
    Settings > Notifications) to be alerted about unsigned programs, new
    programs and new or changed startup items. Energy use is shown in the menu
    bar and dashboard; it does not trigger notifications.
  EOS
end
