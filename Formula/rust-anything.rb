class RustAnything < Formula
  desc "Migrate apps to Rust one piece at a time, checked against recorded behavior"
  homepage "https://rustanything.ai"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/erkamyaman/rust-anything/releases/download/v5.1.1/rust-anything-v5.1.1-aarch64-apple-darwin.tar.gz"
      sha256 "c9c3b1d9d0e8ad52a14dc2f975e690e875562dfae24ae27b3cbc845331603963"
    end
    on_intel do
      url "https://github.com/erkamyaman/rust-anything/releases/download/v5.1.1/rust-anything-v5.1.1-x86_64-apple-darwin.tar.gz"
      sha256 "eff8e423b536a2a6d242dce379df8048c85e71c5a36493baf2ad64f47106e675"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/erkamyaman/rust-anything/releases/download/v5.1.1/rust-anything-v5.1.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2d4b565c156699a2eb84b73658001fab8c87f1e8f8b169a90cf47a989a84765a"
    end
    on_intel do
      url "https://github.com/erkamyaman/rust-anything/releases/download/v5.1.1/rust-anything-v5.1.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fa95403075923fbd40169f9f02c44771ac674b981e75041affeec607deccf48f"
    end
  end

  def install
    bin.install "rust-anything"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rust-anything --version")
  end
end
