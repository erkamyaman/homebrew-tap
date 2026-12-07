class RustAnything < Formula
  desc "Migrate apps to Rust one piece at a time, checked against recorded behavior"
  homepage "https://rustanything.ai"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/erkamyaman/rust-anything/releases/download/v5.2.0/rust-anything-v5.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "5861caad6f85b03a078a8c331c75687cf55203605922c483580e248eeb8c5b87"
    end
    on_intel do
      url "https://github.com/erkamyaman/rust-anything/releases/download/v5.2.0/rust-anything-v5.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "4dc5d1acb668b37d42485a6d3144a2a7acc41fe5d304b8543db429eba9922678"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/erkamyaman/rust-anything/releases/download/v5.2.0/rust-anything-v5.2.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "af1f405fb24bfb55dd1d558b4ee35e181c4e32c99bec35686e346030db486e05"
    end
    on_intel do
      url "https://github.com/erkamyaman/rust-anything/releases/download/v5.2.0/rust-anything-v5.2.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6ed64b50643e2513e75cd9fe762ad191f9bc2da91bb5933b25e392d50c23e455"
    end
  end

  def install
    bin.install "rust-anything"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rust-anything --version")
  end
end
