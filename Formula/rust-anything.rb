class RustAnything < Formula
  desc "Migrate apps to Rust one piece at a time, checked against recorded behavior"
  homepage "https://rustanything.ai"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/erkamyaman/rust-anything/releases/download/v5.3.1/rust-anything-v5.3.1-aarch64-apple-darwin.tar.gz"
      sha256 "15c3324a5a2b10aa80e6a131fa5b994c4843848dd75c91574c8fd190ab171b93"
    end
    on_intel do
      url "https://github.com/erkamyaman/rust-anything/releases/download/v5.3.1/rust-anything-v5.3.1-x86_64-apple-darwin.tar.gz"
      sha256 "8f0cc1eca2725866bc34c7db9f0ed9db452f5115bf0819b0afd59ee716ff7667"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/erkamyaman/rust-anything/releases/download/v5.3.1/rust-anything-v5.3.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1d0c74d03be6b5dcb786929aac32e85827769ad3d4d3cbd405a5698bafc0a9b5"
    end
    on_intel do
      url "https://github.com/erkamyaman/rust-anything/releases/download/v5.3.1/rust-anything-v5.3.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "65ac50b4a4b54017cf87c229e91946745cf5f8a5fedd94775e8b6b249ac3b8cc"
    end
  end

  def install
    bin.install "rust-anything"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rust-anything --version")
  end
end
