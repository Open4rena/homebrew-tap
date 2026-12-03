class O4 < Formula
  desc "Multi-provider agentic coding assistant for the terminal"
  homepage "https://github.com/Open4rena/o4-releases"
  # macOS releases ship for Apple Silicon only. Homebrew needs a URL on
  # every platform it loads the formula on, so the Apple Silicon build is
  # the unconditional default and each Linux platform overrides it; the
  # arch requirement is what stops an install on an Intel Mac.
  url "https://github.com/Open4rena/o4-releases/releases/download/v0.4.82/o4-macos-arm64.tar.gz"
  sha256 "0b3e991535614b1c47f2ff117970b3d2db4e368b35ee9812e27e1ef55b9fbc6f"
  # Proprietary: distributed under the EULA in the releases repository.
  license :cannot_represent

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/Open4rena/o4-releases/releases/download/v0.4.82/o4-linux-arm64.tar.gz"
      sha256 "ae96635c9ad71fd5922f2f951053319860f8e373139941e99d7a6c9d65e71515"
    end

    on_intel do
      url "https://github.com/Open4rena/o4-releases/releases/download/v0.4.82/o4-linux-x86_64.tar.gz"
      sha256 "c01778e2b4f12c4b522a35d56a0ffff4614d37d0951f65737feb8be262eeb7bb"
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
