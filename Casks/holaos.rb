cask "holaos" do
  arch arm: "arm64", intel: "amd64"

  version "0.2.4"
  sha256 arm:   "1466db11141d9814eb74c49a2673ef313c72c3e5743c2f076afe850e3f0f7d2a",
         intel: "35d680dad314a0072321783d4c19571fc8e48c61b80832d5488c795d4d47f8c6"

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
