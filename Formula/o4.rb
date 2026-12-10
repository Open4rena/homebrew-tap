class O4 < Formula
  desc "Multi-provider agentic coding assistant for the terminal"
  homepage "https://github.com/Open4rena/o4-releases"
  # macOS releases ship for Apple Silicon only. Homebrew needs a URL on
  # every platform it loads the formula on, so the Apple Silicon build is
  # the unconditional default and each Linux platform overrides it; the
  # arch requirement is what stops an install on an Intel Mac.
  url "https://github.com/Open4rena/o4-releases/releases/download/v0.5.31/o4-macos-arm64.tar.gz"
  sha256 "ff011114d431a55fea7e8ba9da84c5539ec7b99eaed0aed636c1f77e886e4bd4"
  # Proprietary: distributed under the EULA in the releases repository.
  license :cannot_represent

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/Open4rena/o4-releases/releases/download/v0.5.31/o4-linux-arm64.tar.gz"
      sha256 "623f7ad7ef541cbe943b4185dfc18c6eafe6eb9ff3f4d27d6b9b335b872fa345"
    end

    on_intel do
      url "https://github.com/Open4rena/o4-releases/releases/download/v0.5.31/o4-linux-x86_64.tar.gz"
      sha256 "372645684f02dc35bda8b25ba28f3ed2b71ab1e23a880bca6a26aac545b4c659"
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
