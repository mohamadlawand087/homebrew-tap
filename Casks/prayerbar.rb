cask "prayerbar" do
  version "2.1.0"
  sha256 "43adc9ca7b2249956d46e71b5f2f868a0ec2350b3c7c25b249061df719527c28"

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
