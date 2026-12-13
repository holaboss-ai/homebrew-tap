cask "holaos" do
  arch arm: "arm64", intel: "amd64"

  version "0.2.2"
  sha256 arm:   "3fcef31b836e0e3e0c74886621766649e7c6a30374c7046f36a7930273f9237d",
         intel: "06d48bf9381e320c7fc62e5e56a45840cc98d2be294a1b2752ebf93760cfeb8d"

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
