cask "prayerbar" do
  version "2.2.0"
  sha256 "afc8630ece839f975317888374933f88d086bebc744f112a6601cd39c9f6f009"

  url "https://github.com/mohamadlawand087/Mac-prayer/releases/download/v#{version}/PrayerBar-#{version}.zip"
  name "PrayerBar"
  desc "Menu bar prayer times with a colour countdown to the next prayer"
  homepage "https://github.com/mohamadlawand087/Mac-prayer"

  auto_updates false
  depends_on macos: :ventura

  app "PrayerBar.app"

  uninstall quit:       "app.prayerbar.PrayerBar",
            login_item: "PrayerBar"

  zap trash: "~/Library/Preferences/app.prayerbar.PrayerBar.plist"

  caveats <<~EOS
    PrayerBar lives in the menu bar; it has no Dock icon.

    Allow location when macOS asks so prayer times match where you are, or
    choose a city by hand in Settings. Allow notifications to be alerted at
    prayer time.
  EOS
end
