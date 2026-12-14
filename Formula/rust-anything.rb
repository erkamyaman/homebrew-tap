class RustAnything < Formula
  desc "Migrate apps to Rust one piece at a time, checked against recorded behavior"
  homepage "https://rustanything.ai"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/erkamyaman/rust-anything/releases/download/v6.1.0/rust-anything-v6.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "093a335896b5ac57ab95efaef071bbf74dabd15450748539935ba16d962f037d"
    end
    on_intel do
      url "https://github.com/erkamyaman/rust-anything/releases/download/v6.1.0/rust-anything-v6.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "6a8e6661d3600ecc1f4fa6731def713fcc70cdb46751df1bb8efab7be08fa907"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/erkamyaman/rust-anything/releases/download/v6.1.0/rust-anything-v6.1.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8cc614d892c64188f751bdf020e65d5bd84c8f66f1b4e908cb8a89f331380dd5"
    end
    on_intel do
      url "https://github.com/erkamyaman/rust-anything/releases/download/v6.1.0/rust-anything-v6.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c4977e905bc798a7cb33a76b256a806df1af1aa6632e75b84fc00cd600dad28c"
    end
  end

  def install
    bin.install "rust-anything"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rust-anything --version")
  end
end
