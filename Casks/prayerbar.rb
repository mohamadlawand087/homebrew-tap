cask "prayerbar" do
  version "2.0.1"
  sha256 "d82054981d52e952b7d0cfea8609165dd1db8624f92567d8962d67860d84791c"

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
