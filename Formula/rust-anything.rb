class RustAnything < Formula
  desc "Migrate apps to Rust one piece at a time, checked against recorded behavior"
  homepage "https://rustanything.ai"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/erkamyaman/rust-anything/releases/download/v6.4.0/rust-anything-v6.4.0-aarch64-apple-darwin.tar.gz"
      sha256 "ab6b63e8f0d7618b6c3d4b83c650458084fc678b5ab660d995b6301989df2f93"
    end
    on_intel do
      url "https://github.com/erkamyaman/rust-anything/releases/download/v6.4.0/rust-anything-v6.4.0-x86_64-apple-darwin.tar.gz"
      sha256 "27bfe3c11372dfb144e67984cdf16b673419c8a60950ff485f36538e22dc12aa"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/erkamyaman/rust-anything/releases/download/v6.4.0/rust-anything-v6.4.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "de5f932cfda2c6d484db17048ef7619d329b3acbfea3952c6f30c86d55338e12"
    end
    on_intel do
      url "https://github.com/erkamyaman/rust-anything/releases/download/v6.4.0/rust-anything-v6.4.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "bbf569b887b68f2d213bddf6865c844d3970a5fe105dd3f52177f82f7c9284ad"
    end
  end

  def install
    bin.install "rust-anything"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rust-anything --version")
  end
end
