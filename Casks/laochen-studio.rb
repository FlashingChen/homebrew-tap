cask "laochen-studio" do
  arch arm: "arm64"
  version "0.7.2"
  sha256 "70d4049fb71033d865c862c68d2d9aecd8bd63afff0bdbf360823111ddd05aff"

  url "https://github.com/FlashingChen/laochen-studio/releases/download/v#{version}/LaochenStudio-v#{version}-macos-#{arch}.zip"
  name "Laochen Studio"
  desc "Agent-native open-source macOS screen recorder & lightweight editor"
  homepage "https://studio.chenyuxia.com/"

  depends_on arch: :arm64
  depends_on macos: :sequoia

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
