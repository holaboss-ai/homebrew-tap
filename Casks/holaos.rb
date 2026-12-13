cask "holaos" do
  arch arm: "arm64", intel: "amd64"

  version "0.2.1"
  sha256 arm:   "2415481751a589f033557dc2f26937054da262398ffaf22102cf4581c9657787",
         intel: "857dde46aa8bb23314a386b4b53fca9e453f91ba5866b9795d7dc62ff2cde64d"

  url "https://github.com/holaboss-ai/holaOS-app/releases/download/v#{version}/holaos-darwin-#{arch}.zip"
  name "holaOS"
  desc "Run models and agents on your own computer"
  homepage "https://github.com/holaboss-ai/holaOS-app"

  livecheck do
    url :url
    strategy :github_latest
  end

  # macOS 12 or later; Homebrew reads a bare symbol as "this or newer"
  # holaOS replaces itself; brew leaves it to that, and  skips it
  auto_updates true
  depends_on macos: :monterey

  app "holaOS.app"
  binary "#{appdir}/holaOS.app/Contents/MacOS/holaos"

  zap trash: "~/.config/holaos"
end
