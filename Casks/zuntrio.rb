cask "zuntrio" do
  version "1.0.0-rc.1"
  sha256 "e1cde883360483a7f5324ba63aef1add0f1527b6d7be125f51ec4a7b483b7acf"

  url "https://github.com/Zuntrio/zuntrio/releases/download/v#{version}/Zuntrio.zip"
  name "Zuntrio"
  desc "Keyboard-first window manager"
  homepage "https://zuntrio.app/"

  # Zuntrio is in pre-release, so include GitHub pre-releases. Drop the block after the first stable release.
  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+(?:-(?:beta|rc)\.\d+)?)$/i)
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
