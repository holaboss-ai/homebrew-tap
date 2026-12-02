class HolaosCli < Formula
  desc "Run models and agents on your own computer (command line)"
  homepage "https://github.com/holaboss-ai/holaOS-app"
  version "0.2.0"

  on_macos do
    on_arm do
      url "https://github.com/holaboss-ai/holaOS-app/releases/download/v0.2.0/holaos-cli-darwin-arm64"
      sha256 "2469d85f131ca3ce3a71b45b7274a0c30c66c87ca9975813590b236980c70350"
    end
    on_intel do
      url "https://github.com/holaboss-ai/holaOS-app/releases/download/v0.2.0/holaos-cli-darwin-amd64"
      sha256 "2957e888da15c0f0b737b6aad2805e3c8023bbd524c166b027a0f38e45e95ee1"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/holaboss-ai/holaOS-app/releases/download/v0.2.0/holaos-cli-linux-arm64"
      sha256 "b53c12799aef32e7d27abbba24a10dc93ce7da857dd0b79d0096d92ad84ebab7"
    end
    on_intel do
      url "https://github.com/holaboss-ai/holaOS-app/releases/download/v0.2.0/holaos-cli-linux-amd64"
      sha256 "3d18232fb64e3723d0a8ac3346d90632c4ee47287d41cc39de77cc40792c6897"
    end
  end

  def install
    bin.install Dir["holaos-cli-*"].first => "holaos"
  end

  test do
    assert_match "holaos #{version}", shell_output("#{bin}/holaos --version")
  end
end
