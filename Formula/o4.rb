class O4 < Formula
  desc "Multi-provider agentic coding assistant for the terminal"
  homepage "https://github.com/Open4rena/o4-releases"
  # macOS releases ship for Apple Silicon only. Homebrew needs a URL on
  # every platform it loads the formula on, so the Apple Silicon build is
  # the unconditional default and each Linux platform overrides it; the
  # arch requirement is what stops an install on an Intel Mac.
  url "https://github.com/Open4rena/o4-releases/releases/download/v0.5.32/o4-macos-arm64.tar.gz"
  sha256 "d0bf7b77c67430d43655d1ed2ee28bb5b8d58fda82a0065dee688081a8f366fd"
  # Proprietary: distributed under the EULA in the releases repository.
  license :cannot_represent

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/Open4rena/o4-releases/releases/download/v0.5.32/o4-linux-arm64.tar.gz"
      sha256 "0b62912da255af08e8582eea93c0680a8a0e8ad2b0666799242b2de3757eaba5"
    end

    on_intel do
      url "https://github.com/Open4rena/o4-releases/releases/download/v0.5.32/o4-linux-x86_64.tar.gz"
      sha256 "1971fd5f4d3efdfc16a4b45f957d60076cc09489fef60f8845617c4830e6c293"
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
