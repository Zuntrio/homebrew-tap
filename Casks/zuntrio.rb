cask "zuntrio" do
  version "1.0.0-rc.2"
  sha256 "4a9d81b625ee33c591706dc3d5736ef51c47d2fb550d0659321650d4bbfab307"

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
