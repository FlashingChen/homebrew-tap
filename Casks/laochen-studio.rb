cask "laochen-studio" do
  arch arm: "arm64"
  version "0.7.3"
  sha256 "7b0783dd1824532b3c196e764420a67ec9197d94dff17df98e47d89a183d8298"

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
