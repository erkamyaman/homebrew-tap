class RustAnything < Formula
  desc "Migrate apps to Rust one piece at a time, checked against recorded behavior"
  homepage "https://rustanything.ai"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/erkamyaman/rust-anything/releases/download/v5.3.0/rust-anything-v5.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "16160431df699e067cf07892262de4cd5c4578f2225bddbaba841d2ee2f3485c"
    end
    on_intel do
      url "https://github.com/erkamyaman/rust-anything/releases/download/v5.3.0/rust-anything-v5.3.0-x86_64-apple-darwin.tar.gz"
      sha256 "f6de6073d0585757e26cc1599cd34676efe3a90834024f2aa89e55fac307651a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/erkamyaman/rust-anything/releases/download/v5.3.0/rust-anything-v5.3.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9897fcd706c2ba3ce14b94cb2b59293034a8b1a1d1b606b47ad6ef800ed9117d"
    end
    on_intel do
      url "https://github.com/erkamyaman/rust-anything/releases/download/v5.3.0/rust-anything-v5.3.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e78788844262f0e05533bfd6448152e95b6f1a11afd88ba37aa4bbc54cc8b2ba"
    end
  end

  def install
    bin.install "rust-anything"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rust-anything --version")
  end
end
