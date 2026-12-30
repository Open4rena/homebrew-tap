class O4 < Formula
  desc "Multi-provider agentic coding assistant for the terminal"
  homepage "https://github.com/Open4rena/o4-releases"
  # macOS releases ship for Apple Silicon only. Homebrew needs a URL on
  # every platform it loads the formula on, so the Apple Silicon build is
  # the unconditional default and each Linux platform overrides it; the
  # arch requirement is what stops an install on an Intel Mac.
  url "https://github.com/Open4rena/o4-releases/releases/download/v0.5.49/o4-macos-arm64.tar.gz"
  sha256 "c9559ce5cf746fd7ee47d19dfddd6496adc9c55a6215478e8b794022731f5127"
  # Proprietary: distributed under the EULA in the releases repository.
  license :cannot_represent

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/Open4rena/o4-releases/releases/download/v0.5.49/o4-linux-arm64.tar.gz"
      sha256 "4399dd353ea4b9600e56165d0ff3fe20ac64f05eb72870ce3cb09864e5fd13f7"
    end

    on_intel do
      url "https://github.com/Open4rena/o4-releases/releases/download/v0.5.49/o4-linux-x86_64.tar.gz"
      sha256 "f378fe974dd8caf451188d0b2234d8fcc8a5a198062c996159004f31c5c9cd16"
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
