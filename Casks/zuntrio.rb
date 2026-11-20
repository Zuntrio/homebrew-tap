cask "zuntrio" do
  version "0.1.0-beta.2"
  sha256 "f3a3de345035642c93408af4c68db08037b12fd73d6fbcec0d5930c2e501f4aa"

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
