class HolaosCli < Formula
  desc "Run models and agents on your own computer (command line)"
  homepage "https://github.com/holaboss-ai/holaOS-app"
  version "0.2.2"

  on_macos do
    on_arm do
      url "https://github.com/holaboss-ai/holaOS-app/releases/download/v0.2.2/holaos-cli-darwin-arm64"
      sha256 "14cdbf0c46204508df26d64516140a2b31da8d672c2697001405822857c15d79"
    end
    on_intel do
      url "https://github.com/holaboss-ai/holaOS-app/releases/download/v0.2.2/holaos-cli-darwin-amd64"
      sha256 "67154ec3d562baf25caac17e712b0bed455ecb74ac82b358abce8f94b2e10c14"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/holaboss-ai/holaOS-app/releases/download/v0.2.2/holaos-cli-linux-arm64"
      sha256 "3c80ee8875548148b2a77c43ca08251ce300312d9b5bf6e038eca02edb8a348d"
    end
    on_intel do
      url "https://github.com/holaboss-ai/holaOS-app/releases/download/v0.2.2/holaos-cli-linux-amd64"
      sha256 "f3c6d7d084a4722e21645f7d3e570652f99b72c49e2c16d4c6fde888157f3827"
    end
  end

  def install
    bin.install Dir["holaos-cli-*"].first => "holaos"
  end

  test do
    assert_match "holaos #{version}", shell_output("#{bin}/holaos --version")
  end
end
