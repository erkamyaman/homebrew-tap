class RustAnything < Formula
  desc "Migrate apps to Rust one piece at a time, checked against recorded behavior"
  homepage "https://rustanything.ai"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/erkamyaman/rust-anything/releases/download/v6.3.0/rust-anything-v6.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "4ca3971fa56c23700103b8beeb2d17d37a1a0f2e98f82931abe4e6b03130dbbd"
    end
    on_intel do
      url "https://github.com/erkamyaman/rust-anything/releases/download/v6.3.0/rust-anything-v6.3.0-x86_64-apple-darwin.tar.gz"
      sha256 "e238b25f066fc24c7060723c841ca3894d9597e697559ea134a1d6ecd4e21c80"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/erkamyaman/rust-anything/releases/download/v6.3.0/rust-anything-v6.3.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "cb5a5c56356dab773c9f077ae5f2d1a4b45fa7dc712c3e0e6a176745c82afcc9"
    end
    on_intel do
      url "https://github.com/erkamyaman/rust-anything/releases/download/v6.3.0/rust-anything-v6.3.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5222c9e87721f2cbe0a1c60b402c1127ecfac03551133c30d3ed3f62a78b6b46"
    end
  end

  def install
    bin.install "rust-anything"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rust-anything --version")
  end
end
