class RustAnything < Formula
  desc "Migrate apps to Rust one piece at a time, checked against recorded behavior"
  homepage "https://rustanything.ai"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/erkamyaman/rust-anything/releases/download/v6.4.1/rust-anything-v6.4.1-aarch64-apple-darwin.tar.gz"
      sha256 "054bbfd83ea671fe653584d65e345bbe27359d19b93fffb6a0b6f1d6767018af"
    end
    on_intel do
      url "https://github.com/erkamyaman/rust-anything/releases/download/v6.4.1/rust-anything-v6.4.1-x86_64-apple-darwin.tar.gz"
      sha256 "e0c62cd6510dbd92021699a7243ba02defd1569f016096757f3db1856a79fc80"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/erkamyaman/rust-anything/releases/download/v6.4.1/rust-anything-v6.4.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7efebcc948628aa882a11d7977c0c1b78ab07d0ef8be69d17afab59bd6726da4"
    end
    on_intel do
      url "https://github.com/erkamyaman/rust-anything/releases/download/v6.4.1/rust-anything-v6.4.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9ea2b2e77f34e288bd37bf5ca41ccbd23e368721f7013cdb7ec1dae999b51f79"
    end
  end

  def install
    bin.install "rust-anything"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rust-anything --version")
  end
end
