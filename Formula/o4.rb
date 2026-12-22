class O4 < Formula
  desc "Multi-provider agentic coding assistant for the terminal"
  homepage "https://github.com/Open4rena/o4-releases"
  # macOS releases ship for Apple Silicon only. Homebrew needs a URL on
  # every platform it loads the formula on, so the Apple Silicon build is
  # the unconditional default and each Linux platform overrides it; the
  # arch requirement is what stops an install on an Intel Mac.
  url "https://github.com/Open4rena/o4-releases/releases/download/v0.5.46/o4-macos-arm64.tar.gz"
  sha256 "29cab360107762b5f4f7ea84d9b65da521beb4a76a7fc95e97bc684cea9cfaf7"
  # Proprietary: distributed under the EULA in the releases repository.
  license :cannot_represent

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/Open4rena/o4-releases/releases/download/v0.5.46/o4-linux-arm64.tar.gz"
      sha256 "b07cc03281ca52025fa6d618b5654b71c1c449810f334957e25e20be310d6dbb"
    end

    on_intel do
      url "https://github.com/Open4rena/o4-releases/releases/download/v0.5.46/o4-linux-x86_64.tar.gz"
      sha256 "1ac7e332ad035f19214d8e9fac59b6ed0742d49c1b2bd63a913ac86044ba9d1a"
    end
  end

  # Each archive holds a single platform-named binary; install it as `o4`.
  def install
    bin.install Dir["o4-*"].fetch(0) => "o4"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/o4 --version")
  end
end
