cask "snapmark" do
  version "0.7.1"
  sha256 "29ad462e1ca0b75d6025e01974d330ceba8733ab456a6a6fbc3b75a6f1bde87a"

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
