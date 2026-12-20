cask "trove" do
  version "0.1.1"
  sha256 "ea2ab163edb2e871964b6bc1076565e36ba80e576d71684d995dac2bf9c09eef"

  url "https://github.com/gorkemblm/trove/releases/download/v#{version}/Trove-#{version}.dmg"
  name "Trove"
  desc "Encrypted clipboard history"
  homepage "https://gorkemblm.github.io/trove/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "Trove.app"

  # The history itself lives in the folder chosen in Trove's setup and is not removed here.
  zap trash: [
    "~/Library/Application Scripts/com.iokoda.clipboard",
    "~/Library/Containers/com.iokoda.clipboard",
  ]
end
