class HolaosCli < Formula
  desc "Run models and agents on your own computer (command line)"
  homepage "https://github.com/holaboss-ai/holaOS-app"
  version "0.2.4"

  on_macos do
    on_arm do
      url "https://github.com/holaboss-ai/holaOS-app/releases/download/v0.2.4/holaos-cli-darwin-arm64"
      sha256 "c3daac237d9c0fd5673c63cc4a38e984f946e0c675536999a6910db7ca9f8708"
    end
    on_intel do
      url "https://github.com/holaboss-ai/holaOS-app/releases/download/v0.2.4/holaos-cli-darwin-amd64"
      sha256 "0afa7a8a7d9cad6d7aac86eda1d865f50328cd8924fc9b1cdd581faae330eff5"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/holaboss-ai/holaOS-app/releases/download/v0.2.4/holaos-cli-linux-arm64"
      sha256 "340d2567043ba54e0e7f9b68a46918a4d2d30ad6a43cf17d80ada41b2646f38e"
    end
    on_intel do
      url "https://github.com/holaboss-ai/holaOS-app/releases/download/v0.2.4/holaos-cli-linux-amd64"
      sha256 "a42ac87f80c0d628fcaa6e7b6e1866bde270eb1bceb951c75ae503fb65926899"
    end
  end

  def install
    bin.install Dir["holaos-cli-*"].first => "holaos"
  end

  test do
    assert_match "holaos #{version}", shell_output("#{bin}/holaos --version")
  end
end
