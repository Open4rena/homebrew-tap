class O4 < Formula
  desc "Multi-provider agentic coding assistant for the terminal"
  homepage "https://github.com/Open4rena/o4-releases"
  # macOS releases ship for Apple Silicon only. Homebrew needs a URL on
  # every platform it loads the formula on, so the Apple Silicon build is
  # the unconditional default and each Linux platform overrides it; the
  # arch requirement is what stops an install on an Intel Mac.
  url "https://github.com/Open4rena/o4-releases/releases/download/v0.4.71/o4-macos-arm64.tar.gz"
  sha256 "9bc4c9f03836af0af92ce5b3f8e64288c190ce878a7167d139ce740952bc5d00"
  # Proprietary: distributed under the EULA in the releases repository.
  license :cannot_represent

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/Open4rena/o4-releases/releases/download/v0.4.71/o4-linux-arm64.tar.gz"
      sha256 "9f7a1457bca6a3b83c3d790eb4e51944975b53843553288eb389b47ec583fec5"
    end

    on_intel do
      url "https://github.com/Open4rena/o4-releases/releases/download/v0.4.71/o4-linux-x86_64.tar.gz"
      sha256 "8761be106d524b4641de58d11717c5df2862168ad00c97e37cccdb021fc957b1"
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
