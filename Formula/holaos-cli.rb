class HolaosCli < Formula
  desc "Run models and agents on your own computer (command line)"
  homepage "https://github.com/holaboss-ai/holaOS-app"
  version "0.2.5"

  on_macos do
    on_arm do
      url "https://github.com/holaboss-ai/holaOS-app/releases/download/v0.2.5/holaos-cli-darwin-arm64"
      sha256 "d009dfdaa44bf8d899fc027088b2b5db3a84c4b2d2fe337b1d5c429902e0f29e"
    end
    on_intel do
      url "https://github.com/holaboss-ai/holaOS-app/releases/download/v0.2.5/holaos-cli-darwin-amd64"
      sha256 "283d5951178ddc7ec35b4c3770a1e9cb779d4520b9f1c88f5ec32a89d83ac855"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/holaboss-ai/holaOS-app/releases/download/v0.2.5/holaos-cli-linux-arm64"
      sha256 "b1c6965f68855a3c93bb8de5840e8ac12d76ff3788cdb1f706c216b460a0f095"
    end
    on_intel do
      url "https://github.com/holaboss-ai/holaOS-app/releases/download/v0.2.5/holaos-cli-linux-amd64"
      sha256 "51a5564d91fcfdcad74236489ab09aa2c51484dcca6e43c8a3d0ba0793682f0b"
    end
  end

  def install
    bin.install Dir["holaos-cli-*"].first => "holaos"
  end

  test do
    assert_match "holaos #{version}", shell_output("#{bin}/holaos --version")
  end
end
