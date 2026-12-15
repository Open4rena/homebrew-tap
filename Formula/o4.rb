class O4 < Formula
  desc "Multi-provider agentic coding assistant for the terminal"
  homepage "https://github.com/Open4rena/o4-releases"
  # macOS releases ship for Apple Silicon only. Homebrew needs a URL on
  # every platform it loads the formula on, so the Apple Silicon build is
  # the unconditional default and each Linux platform overrides it; the
  # arch requirement is what stops an install on an Intel Mac.
  url "https://github.com/Open4rena/o4-releases/releases/download/v0.5.42/o4-macos-arm64.tar.gz"
  sha256 "c5647f1a266e9e498f9bbbf6525369743513c4a8754571f9f3455ba3cc1efbb8"
  # Proprietary: distributed under the EULA in the releases repository.
  license :cannot_represent

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/Open4rena/o4-releases/releases/download/v0.5.42/o4-linux-arm64.tar.gz"
      sha256 "dc47f794e4106713dd630a0b1d46c8fb1b56e3638d4ee124b19b95baf1fe24c4"
    end

    on_intel do
      url "https://github.com/Open4rena/o4-releases/releases/download/v0.5.42/o4-linux-x86_64.tar.gz"
      sha256 "29f4ce357c5e17857cf83c72d88f3da1307b3a72affb27c978b06e8a1be33328"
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
