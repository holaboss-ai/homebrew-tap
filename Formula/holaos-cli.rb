class HolaosCli < Formula
  desc "Run models and agents on your own computer (command line)"
  homepage "https://github.com/holaboss-ai/holaOS-app"
  version "0.2.1"

  on_macos do
    on_arm do
      url "https://github.com/holaboss-ai/holaOS-app/releases/download/v0.2.1/holaos-cli-darwin-arm64"
      sha256 "5f1d9fcfcb1a9ad19912ff1a35d82727699ae75200f82438c0e2b7bd69d83249"
    end
    on_intel do
      url "https://github.com/holaboss-ai/holaOS-app/releases/download/v0.2.1/holaos-cli-darwin-amd64"
      sha256 "58fdedd2aae217fe2fe8402de9f27c973f5b1620cecfed32cfd78e7227b6b022"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/holaboss-ai/holaOS-app/releases/download/v0.2.1/holaos-cli-linux-arm64"
      sha256 "d00c238cbce7f3968cad915bf8967e49f1d52731411caa282c174891e1104dd3"
    end
    on_intel do
      url "https://github.com/holaboss-ai/holaOS-app/releases/download/v0.2.1/holaos-cli-linux-amd64"
      sha256 "5b2ee265ba38fd1a3dd2a67a0563de5975c0fa8fc6d7190ea72835b343879073"
    end
  end

  def install
    bin.install Dir["holaos-cli-*"].first => "holaos"
  end

  test do
    assert_match "holaos #{version}", shell_output("#{bin}/holaos --version")
  end
end
