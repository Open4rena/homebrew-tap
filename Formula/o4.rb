class O4 < Formula
  desc "Multi-provider agentic coding assistant for the terminal"
  homepage "https://github.com/Open4rena/o4-releases"
  # macOS releases ship for Apple Silicon only. Homebrew needs a URL on
  # every platform it loads the formula on, so the Apple Silicon build is
  # the unconditional default and each Linux platform overrides it; the
  # arch requirement is what stops an install on an Intel Mac.
  url "https://github.com/Open4rena/o4-releases/releases/download/v0.4.77/o4-macos-arm64.tar.gz"
  sha256 "ce2726fcf968ea0a61cb2e02892ca62ac3c53ad5329a8e7a2bb6663c091e0206"
  # Proprietary: distributed under the EULA in the releases repository.
  license :cannot_represent

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/Open4rena/o4-releases/releases/download/v0.4.77/o4-linux-arm64.tar.gz"
      sha256 "209f945a158a0ade8690dee40ea40ae79452a3e890b809af8990fe1ae009e069"
    end

    on_intel do
      url "https://github.com/Open4rena/o4-releases/releases/download/v0.4.77/o4-linux-x86_64.tar.gz"
      sha256 "00099b767d23c06f03f06153faa06c49cd2c608fe22b80e01c0ce7b21eef8754"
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
