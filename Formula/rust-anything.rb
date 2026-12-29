class RustAnything < Formula
  desc "Migrate apps to Rust one piece at a time, checked against recorded behavior"
  homepage "https://rustanything.ai"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/erkamyaman/rust-anything/releases/download/v6.5.0/rust-anything-v6.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "7c2fe9b7687d751bfd650d62bd91e70f7dbd3aecca62222f8cfde4bdb397314a"
    end
    on_intel do
      url "https://github.com/erkamyaman/rust-anything/releases/download/v6.5.0/rust-anything-v6.5.0-x86_64-apple-darwin.tar.gz"
      sha256 "b0593c5cb361af13e4cd7d3166b8b06fa9806da69ee25d141b0318722bad783a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/erkamyaman/rust-anything/releases/download/v6.5.0/rust-anything-v6.5.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ac1b4128145500cd8def0560b2711ab0cfa9a1b89973c54dffb41756bc6ad9f7"
    end
    on_intel do
      url "https://github.com/erkamyaman/rust-anything/releases/download/v6.5.0/rust-anything-v6.5.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "03194b903bb9704097ac0e68b58bdff4cd6ceac4de43f7f5b9d56e2d5be791ff"
    end
  end

  def install
    bin.install "rust-anything"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rust-anything --version")
  end
end
