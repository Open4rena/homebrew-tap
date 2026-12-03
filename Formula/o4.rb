class O4 < Formula
  desc "Multi-provider agentic coding assistant for the terminal"
  homepage "https://github.com/Open4rena/o4-releases"
  # macOS releases ship for Apple Silicon only. Homebrew needs a URL on
  # every platform it loads the formula on, so the Apple Silicon build is
  # the unconditional default and each Linux platform overrides it; the
  # arch requirement is what stops an install on an Intel Mac.
  url "https://github.com/Open4rena/o4-releases/releases/download/v0.4.83/o4-macos-arm64.tar.gz"
  sha256 "8a1d08f9f8f87f68921070571ea35e43cb9b2f4c2ed021f27a93e65f3007991d"
  # Proprietary: distributed under the EULA in the releases repository.
  license :cannot_represent

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/Open4rena/o4-releases/releases/download/v0.4.83/o4-linux-arm64.tar.gz"
      sha256 "206feac76688a8800fffcdd2bf2d79e41d3c7b272056018406d4206f299f4fc7"
    end

    on_intel do
      url "https://github.com/Open4rena/o4-releases/releases/download/v0.4.83/o4-linux-x86_64.tar.gz"
      sha256 "84471c905f266a93525707eef575eae0073978c87860afcac24d74c62823c40d"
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
