cask "zuntrio" do
  version "0.1.0-beta.1"
  sha256 "21998799cc31d8a4bb3a6216014d8103f499c880e05fd97ee3f41b60ffd89a30"

  url "https://github.com/Zuntrio/zuntrio/releases/download/v#{version}/Zuntrio.zip"
  name "Zuntrio"
  desc "Keyboard-first window manager"
  homepage "https://zuntrio.app/"

  livecheck do
    url :url
    strategy :github_releases
  end

  depends_on macos: ">= :sonoma"

  app "Zuntrio.app"

  uninstall quit: "app.zuntrio.Zuntrio"

  zap trash: "~/Library/Preferences/app.zuntrio.Zuntrio.plist"
end
