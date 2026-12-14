class O4 < Formula
  desc "Multi-provider agentic coding assistant for the terminal"
  homepage "https://github.com/Open4rena/o4-releases"
  # macOS releases ship for Apple Silicon only. Homebrew needs a URL on
  # every platform it loads the formula on, so the Apple Silicon build is
  # the unconditional default and each Linux platform overrides it; the
  # arch requirement is what stops an install on an Intel Mac.
  url "https://github.com/Open4rena/o4-releases/releases/download/v0.5.34/o4-macos-arm64.tar.gz"
  sha256 "fe46dacd0ffd2d33c07a37b23e5239b3b3b6ec647bb9575c8346a56a324654ae"
  # Proprietary: distributed under the EULA in the releases repository.
  license :cannot_represent

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/Open4rena/o4-releases/releases/download/v0.5.34/o4-linux-arm64.tar.gz"
      sha256 "239a5f2def627f7b954a79b2b27ec2bd7a8cda6ee85587c652a7aac1b6baaa70"
    end

    on_intel do
      url "https://github.com/Open4rena/o4-releases/releases/download/v0.5.34/o4-linux-x86_64.tar.gz"
      sha256 "d82d79b779bc082f68ae4a9f352f7ef723723149bb7bb7eb561bdd16a5c47256"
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
