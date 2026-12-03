cask "shellwing" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.5.0"
  sha256 arm:   "30dac7f115a7af4ea8c741bd58d70b897f1c12fc72fb23e0300fdb99f964648e",
         intel: "395d634c5305918dfef05b1b1343576fc414ba0b1844567c1319563a89fb47cb"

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
