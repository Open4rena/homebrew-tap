class O4 < Formula
  desc "Multi-provider agentic coding assistant for the terminal"
  homepage "https://github.com/Open4rena/o4-releases"
  # macOS releases ship for Apple Silicon only. Homebrew needs a URL on
  # every platform it loads the formula on, so the Apple Silicon build is
  # the unconditional default and each Linux platform overrides it; the
  # arch requirement is what stops an install on an Intel Mac.
  url "https://github.com/Open4rena/o4-releases/releases/download/v0.4.75/o4-macos-arm64.tar.gz"
  sha256 "b744a8230506dfe90e5dd2c74394a656270bee265b9bcf950715ea906e01b3f1"
  # Proprietary: distributed under the EULA in the releases repository.
  license :cannot_represent

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/Open4rena/o4-releases/releases/download/v0.4.75/o4-linux-arm64.tar.gz"
      sha256 "a2fbd959b050b21675f9a63bdf017adddb6e1b6d4cde5fb28f39235a3995e449"
    end

    on_intel do
      url "https://github.com/Open4rena/o4-releases/releases/download/v0.4.75/o4-linux-x86_64.tar.gz"
      sha256 "4579df6cabb63cfc9afe7e90dda7cff42892168b096615bf0645e0ae12bfec40"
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
