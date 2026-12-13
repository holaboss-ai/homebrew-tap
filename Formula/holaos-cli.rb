class HolaosCli < Formula
  desc "Run models and agents on your own computer (command line)"
  homepage "https://github.com/holaboss-ai/holaOS-app"
  version "0.2.3"

  on_macos do
    on_arm do
      url "https://github.com/holaboss-ai/holaOS-app/releases/download/v0.2.3/holaos-cli-darwin-arm64"
      sha256 "ef6aff14eb00e8dfb51196adcd6bb2ab9d6fba5ee651cc5ac303e93c6afc8743"
    end
    on_intel do
      url "https://github.com/holaboss-ai/holaOS-app/releases/download/v0.2.3/holaos-cli-darwin-amd64"
      sha256 "6f2cbc716b92b0f063b2976f49bb85761948c0af45ec458a4830b89c0b7234e9"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/holaboss-ai/holaOS-app/releases/download/v0.2.3/holaos-cli-linux-arm64"
      sha256 "26fd1241df22115f5b18d313a31cc1681a3a9ebee1d233ca937afd4b34f5716c"
    end
    on_intel do
      url "https://github.com/holaboss-ai/holaOS-app/releases/download/v0.2.3/holaos-cli-linux-amd64"
      sha256 "707d13a7f0c708c37e44db95c569a41b6c7efbc07fa86a0def7ad8ac61dd5a4f"
    end
  end

  def install
    bin.install Dir["holaos-cli-*"].first => "holaos"
  end

  test do
    assert_match "holaos #{version}", shell_output("#{bin}/holaos --version")
  end
end
