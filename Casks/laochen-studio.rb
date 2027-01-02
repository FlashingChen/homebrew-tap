cask "laochen-studio" do
  arch arm: "arm64"
  version "0.7.4"
  sha256 "f82bfe97d5ffb743c98ea34720cfde2c26abfcf99a452e74d1cdb02568c4612e"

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
