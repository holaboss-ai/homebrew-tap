cask "holaos" do
  arch arm: "arm64", intel: "amd64"

  version "0.2.5"
  sha256 arm:   "05e717c984bcde07277b9fab74108467eba77dfc815638042976bc0c0d7f4455",
         intel: "862b3209b3d894db56ee6ec298b9173697aa1062c8a90c0df28dc4dd80099350"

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
