class O4 < Formula
  desc "Multi-provider agentic coding assistant for the terminal"
  homepage "https://github.com/Open4rena/o4-releases"
  # macOS releases ship for Apple Silicon only. Homebrew needs a URL on
  # every platform it loads the formula on, so the Apple Silicon build is
  # the unconditional default and each Linux platform overrides it; the
  # arch requirement is what stops an install on an Intel Mac.
  url "https://github.com/Open4rena/o4-releases/releases/download/v0.5.38/o4-macos-arm64.tar.gz"
  sha256 "8b3c49e11b9efb60f17a388a8e6f14f06b8b04329bfd3b4522b26d4588ef19ad"
  # Proprietary: distributed under the EULA in the releases repository.
  license :cannot_represent

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/Open4rena/o4-releases/releases/download/v0.5.38/o4-linux-arm64.tar.gz"
      sha256 "72938b48f92d28418a6f6b3aa4e5add371db28eb65a0d2f6a4575d8413a56312"
    end

    on_intel do
      url "https://github.com/Open4rena/o4-releases/releases/download/v0.5.38/o4-linux-x86_64.tar.gz"
      sha256 "97f654e8d020747a617ff62e9cf665092697997457725588badac4054edc5bc1"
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
