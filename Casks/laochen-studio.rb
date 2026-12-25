cask "laochen-studio" do
  arch arm: "arm64"
  version "0.7.0"
  sha256 "ebf332dbe162b8c5a9ca1f34bc07ca67400fc09f04abd58f9e32aea94c128944"

  url "https://github.com/FlashingChen/laochen-studio/releases/download/v#{version}/LaochenStudio-v#{version}-macos-#{arch}.zip",
      verified: "github.com/FlashingChen/laochen-studio/"
  name "Laochen Studio"
  desc "Agent-native open-source macOS screen recorder & lightweight editor"
  homepage "https://studio.chenyuxia.com/"

  depends_on arch: :arm64
  depends_on macos: ">= :sequoia"

  app "LaochenStudio.app"
  binary "laochen"

  caveats <<~EOS
    GitHub Release builds are currently ad-hoc signed and not Apple-notarized.
    If macOS warns on first launch, clear quarantine once:
      xattr -cr /Applications/LaochenStudio.app
  EOS

  zap trash: [
    "~/Library/Application Support/LaochenStudio",
    "~/Library/Preferences/com.flashingchen.LaochenStudio.plist",
  ]
end
