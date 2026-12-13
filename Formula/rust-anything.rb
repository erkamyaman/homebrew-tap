class RustAnything < Formula
  desc "Migrate apps to Rust one piece at a time, checked against recorded behavior"
  homepage "https://rustanything.ai"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/erkamyaman/rust-anything/releases/download/v6.0.0/rust-anything-v6.0.0-aarch64-apple-darwin.tar.gz"
      sha256 "2ad573f09ac1829a4ad389c1a07b54d988e6ed034e669016974534305e984d26"
    end
    on_intel do
      url "https://github.com/erkamyaman/rust-anything/releases/download/v6.0.0/rust-anything-v6.0.0-x86_64-apple-darwin.tar.gz"
      sha256 "265ade97ccaf325c6c5dbb0571a52902ab6503d9c1fd52fb229634c5cfe794a6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/erkamyaman/rust-anything/releases/download/v6.0.0/rust-anything-v6.0.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3f2c4246048726a43cb2030142b7ec974898a595c8b2e46a891d8f7f436ba594"
    end
    on_intel do
      url "https://github.com/erkamyaman/rust-anything/releases/download/v6.0.0/rust-anything-v6.0.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d12e0e0793440e3834c71ca003a9f449d32ad38ca1df45129904272d49a2f61f"
    end
  end

  def install
    bin.install "rust-anything"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rust-anything --version")
  end
end
