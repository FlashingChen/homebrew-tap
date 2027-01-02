cask "laochen-studio" do
  arch arm: "arm64"
  version "0.7.5"
  sha256 "06e8a9065a46189a4c02f39bb30f5ecaa79599600eb1c6bebf5c4cedf2f127d7"

  url "https://github.com/FlashingChen/laochen-studio/releases/download/v#{version}/LaochenStudio-v#{version}-macos-#{arch}.zip"
  name "Laochen Studio"
  desc "Agent-native open-source macOS screen recorder & lightweight editor"
  homepage "https://studio.chenyuxia.com/"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "LaochenStudio.app"
  binary "laochen"

  zap trash: [
    "~/Library/Application Support/LaochenStudio",
    "~/Library/Preferences/com.flashingchen.LaochenStudio.plist",
  ]
end
