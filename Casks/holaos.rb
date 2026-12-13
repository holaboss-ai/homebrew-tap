cask "holaos" do
  arch arm: "arm64", intel: "amd64"

  version "0.2.3"
  sha256 arm:   "a40e549c9810692c5ce15e47a15c9cf5d37689fd030898801d1f81cb7fd981b3",
         intel: "d2f01385af4734fc3605320ab2fb95aa2bea5b6137e6193c01809b17be8a84e4"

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
