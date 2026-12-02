cask "holaos" do
  arch arm: "arm64", intel: "amd64"

  version "0.2.0"
  sha256 arm:   "ba3daa8b537762465576a42c235322aa5b5b69d1c91df9af1f530a3eb0484153",
         intel: "a953edbb9d2285f5e001c4ae2d73ba0e5c26b9976e4507fb9b96697c8d57082c"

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
