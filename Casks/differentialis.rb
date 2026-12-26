cask "differentialis" do
  version "0.9.0"
  sha256 "078add08302f1ad9d8368a236c7835310b70776b1a0f98f30e9a7afd2009c771"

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
