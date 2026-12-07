class O4 < Formula
  desc "Multi-provider agentic coding assistant for the terminal"
  homepage "https://github.com/Open4rena/o4-releases"
  # macOS releases ship for Apple Silicon only. Homebrew needs a URL on
  # every platform it loads the formula on, so the Apple Silicon build is
  # the unconditional default and each Linux platform overrides it; the
  # arch requirement is what stops an install on an Intel Mac.
  url "https://github.com/Open4rena/o4-releases/releases/download/v0.5.20/o4-macos-arm64.tar.gz"
  sha256 "38237e6152adf28fc90df676bc48ce91afc3539c2549ef0349a092451cc457ff"
  # Proprietary: distributed under the EULA in the releases repository.
  license :cannot_represent

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/Open4rena/o4-releases/releases/download/v0.5.20/o4-linux-arm64.tar.gz"
      sha256 "9c32d10dce6903f8e33657f4c361140ceba454bf401f1a15f3e7bf36b5cc88a8"
    end

    on_intel do
      url "https://github.com/Open4rena/o4-releases/releases/download/v0.5.20/o4-linux-x86_64.tar.gz"
      sha256 "74dcc6b60e904b0cc31bd8ca4a712767266811b6c3868526e043c691cc9e229d"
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
