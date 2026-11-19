cask "zuntrio" do
  version "0.1.0-beta.1"
  sha256 "21998799cc31d8a4bb3a6216014d8103f499c880e05fd97ee3f41b60ffd89a30"

  url "https://github.com/Zuntrio/zuntrio/releases/download/v#{version}/Zuntrio.zip"
  name "Zuntrio"
  desc "Keyboard-first window manager"
  homepage "https://zuntrio.app/"

  # Zuntrio is in beta, so include GitHub pre-releases. Drop the block after the first stable release.
  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+(?:-beta\.\d+)?)$/i)
    strategy :github_releases do |json, regex|
      json.map do |release|
        next if release["draft"]

        match = release["tag_name"]&.match(regex)
        match[1] if match
      end
    end
  end

  depends_on macos: :sonoma

  app "Zuntrio.app"

  uninstall quit: "app.zuntrio.Zuntrio"

  zap trash: "~/Library/Preferences/app.zuntrio.Zuntrio.plist"
end
