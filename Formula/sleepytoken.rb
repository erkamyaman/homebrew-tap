class Sleepytoken < Formula
  desc "Spend leftover AI coding agent tokens overnight on ideas from your notes"
  homepage "https://github.com/erkamyaman/sleepytoken"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/erkamyaman/sleepytoken/releases/download/v1.1.0/sleepytoken-v1.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "9f9a4be78cb19c02fdcc64724608751e5882bb75f57d03bbffdc872a44bec669"
    end

    on_intel do
      url "https://github.com/erkamyaman/sleepytoken/releases/download/v1.1.0/sleepytoken-v1.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "bab2091f8b4d1d723eefe1f1a064fa842948c482078a2edd360c3430ecf57164"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/erkamyaman/sleepytoken/releases/download/v1.1.0/sleepytoken-v1.1.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4f3df6f7814b0dc38520dba71580d877958a4ca6356d45815635ad3e9b6a546a"
    end

    on_intel do
      url "https://github.com/erkamyaman/sleepytoken/releases/download/v1.1.0/sleepytoken-v1.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "916c638e3ffc5f34c7b6b5b559bc7712edc4ba42f0b4e3d94f54ee65bc902653"
    end
  end

  def install
    bin.install "sleepytoken"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sleepytoken --version")
  end
end
