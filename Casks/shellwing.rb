cask "shellwing" do
  arch arm: "aarch64", intel: "x86_64"

  version "1.0.2"
  sha256 arm:   "bdf6f7b4d3a75192ce51e081363efd2a91f90e2d35dca6101c5d3b4e9ff14111",
         intel: "07eb58e8e69e6ed90d2fd4ef3ca48915ab877406f68f675b6963028aa7617a81"

  url "https://github.com/hivepaas/shellwing/releases/download/v#{version}/shellwing_#{version}_macos_#{arch}.app.tar.gz"
  name "shellwing"
  desc "Fast, native SSH client"
  homepage "https://shellwing.app/"

  livecheck do
    url "https://raw.githubusercontent.com/hivepaas/shellwing/release/release.json"
    strategy :json do |json|
      json.dig("channels", "stable")&.delete_prefix("v")
    end
  end

  auto_updates true
  depends_on macos: ">= :ventura"

  app "shellwing.app"

  zap trash: [
    "~/Library/Application Support/shellwing",
    "~/Library/Caches/shellwing",
    "~/Library/Saved Application State/com.hivepaas.shellwing.savedState",
  ]
end
