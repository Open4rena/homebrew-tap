class O4 < Formula
  desc "Multi-provider agentic coding assistant for the terminal"
  homepage "https://github.com/Open4rena/o4-releases"
  # macOS releases ship for Apple Silicon only. Homebrew needs a URL on
  # every platform it loads the formula on, so the Apple Silicon build is
  # the unconditional default and each Linux platform overrides it; the
  # arch requirement is what stops an install on an Intel Mac.
  url "https://github.com/Open4rena/o4-releases/releases/download/v0.5.43/o4-macos-arm64.tar.gz"
  sha256 "fc2ea70d95c32d6e77bd8b1aa97019c4b4cdabbcef73c67b1c6232a1741d9967"
  # Proprietary: distributed under the EULA in the releases repository.
  license :cannot_represent

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/Open4rena/o4-releases/releases/download/v0.5.43/o4-linux-arm64.tar.gz"
      sha256 "bd2422c9c78d13c713bf88c54b2d427ba1ffcc2009bb64c4c3c2cefd8e527bfd"
    end

    on_intel do
      url "https://github.com/Open4rena/o4-releases/releases/download/v0.5.43/o4-linux-x86_64.tar.gz"
      sha256 "6ae27fb497d83e4810236570bf23676ad53a60c22ddcb3b34e8bdf2da2c73dc1"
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
