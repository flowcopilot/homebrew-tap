class Aether < Formula
  desc "Share your personal AI agent with people you trust"
  homepage "https://github.com/flowcopilot/aether"
  version "0.2.0"
  license "Apache-2.0"
  on_macos do
    depends_on macos: :sequoia
    on_arm do
      url "https://github.com/flowcopilot/aether/releases/download/v0.2.0/aether-0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "7cd174e923087b030770ca74ac6bbc4232ae4ffe51d0a567366f8f6bee1001fd"
    end
  end
  on_linux do
    on_arm do
      url "https://github.com/flowcopilot/aether/releases/download/v0.2.0/aether-0.2.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2007c6d7dcbc88b6f0aea711d2b47076222082cc9c76bcbd38b4d41dca8714b5"
    end
    on_intel do
      url "https://github.com/flowcopilot/aether/releases/download/v0.2.0/aether-0.2.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1d45a615d8af48077461d5c240e2e60913ebea3e04f2fcf7b8820aa4102da36d"
    end
  end

  def install
    bin.install "aether"
  end

  test do
    assert_match "aether", shell_output("#{bin}/aether --help")
  end
end
