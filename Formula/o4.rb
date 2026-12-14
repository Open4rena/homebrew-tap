class O4 < Formula
  desc "Multi-provider agentic coding assistant for the terminal"
  homepage "https://github.com/Open4rena/o4-releases"
  # macOS releases ship for Apple Silicon only. Homebrew needs a URL on
  # every platform it loads the formula on, so the Apple Silicon build is
  # the unconditional default and each Linux platform overrides it; the
  # arch requirement is what stops an install on an Intel Mac.
  url "https://github.com/Open4rena/o4-releases/releases/download/v0.5.37/o4-macos-arm64.tar.gz"
  sha256 "ffdefdf614f456977479d1d501f5a0885a7eb7a312f1400c0969ca4bd4d27bbd"
  # Proprietary: distributed under the EULA in the releases repository.
  license :cannot_represent

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/Open4rena/o4-releases/releases/download/v0.5.37/o4-linux-arm64.tar.gz"
      sha256 "8c47789aa3ac3c2d8bbb7fab8cf0e662872af11c205d6c2438837d903a588a11"
    end

    on_intel do
      url "https://github.com/Open4rena/o4-releases/releases/download/v0.5.37/o4-linux-x86_64.tar.gz"
      sha256 "af41111412874e275bbc5bcade3fb88f56f149cfde28bfe8da5e09925139e7d2"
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
