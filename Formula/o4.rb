class O4 < Formula
  desc "Multi-provider agentic coding assistant for the terminal"
  homepage "https://github.com/Open4rena/o4-releases"
  # macOS releases ship for Apple Silicon only. Homebrew needs a URL on
  # every platform it loads the formula on, so the Apple Silicon build is
  # the unconditional default and each Linux platform overrides it; the
  # arch requirement is what stops an install on an Intel Mac.
  url "https://github.com/Open4rena/o4-releases/releases/download/v0.5.48/o4-macos-arm64.tar.gz"
  sha256 "3e7deb7391813ea62e0d1ce419e995b6baca02c5773a036c3dce38a877c6e19e"
  # Proprietary: distributed under the EULA in the releases repository.
  license :cannot_represent

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/Open4rena/o4-releases/releases/download/v0.5.48/o4-linux-arm64.tar.gz"
      sha256 "b4b06235c1da7d062c6d7f2459dd237c1366b0859f99f6e9e25c03744bf02d9b"
    end

    on_intel do
      url "https://github.com/Open4rena/o4-releases/releases/download/v0.5.48/o4-linux-x86_64.tar.gz"
      sha256 "38c35355855160beec375476bace121605dded9041da0d4b7e085b2a820642e8"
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
