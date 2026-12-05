cask "snapmark" do
  version "0.13.0"
  sha256 "5cddec70402d49f8d4bc6decdf482586af7c13debd250dc96589b0f6694e8389"

  url "https://github.com/kimmin1kk/snapmark/releases/download/v#{version}/Snapmark-#{version}.zip"
  name "Snapmark"
  desc "Menu bar screenshot, screen recording and video editor"
  homepage "https://github.com/kimmin1kk/snapmark"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sonoma"

  app "Snapmark.app"

  zap trash: [
    "~/Library/Preferences/dev.snapmark.app.plist",
  ]

  caveats <<~EOS
    Snapmark is not notarized by Apple yet, so macOS blocks it the first time.
    Open it once, then go to System Settings → Privacy & Security and click "Open Anyway".

    Snapmark needs the Screen & System Audio Recording permission.
    After each upgrade, macOS may ask for it again until signed builds are available.
  EOS
end
