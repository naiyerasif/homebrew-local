cask "differentialis" do
  version "0.8.0"
  sha256 "9217bde4e9e7bfb797bced0074074531fea9b108f6062d52909540a23a7d3b46"

  url "https://github.com/yennster/differentialis/releases/download/v#{version}/Differentialis-#{version}.dmg"
  name "Differentialis"
  desc "Diff and merge app for text, images, folders and git history"
  homepage "https://www.differentialis.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :tahoe

  app "Differentialis.app"

  zap trash: [
    "~/Library/Application Support/app.differentialis.Differentialis",
    "~/Library/Caches/app.differentialis.Differentialis",
    "~/Library/Preferences/app.differentialis.Differentialis.plist",
    "~/Library/Saved Application State/app.differentialis.Differentialis.savedState",
  ]
end
