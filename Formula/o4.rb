class O4 < Formula
  desc "Multi-provider agentic coding assistant for the terminal"
  homepage "https://github.com/Open4rena/o4-releases"
  # macOS releases ship for Apple Silicon only. Homebrew needs a URL on
  # every platform it loads the formula on, so the Apple Silicon build is
  # the unconditional default and each Linux platform overrides it; the
  # arch requirement is what stops an install on an Intel Mac.
  url "https://github.com/Open4rena/o4-releases/releases/download/v0.5.40/o4-macos-arm64.tar.gz"
  sha256 "4900fc7728ac06dd86e97281882f580a3f6d1b8bded07a72519e25072238eb70"
  # Proprietary: distributed under the EULA in the releases repository.
  license :cannot_represent

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/Open4rena/o4-releases/releases/download/v0.5.40/o4-linux-arm64.tar.gz"
      sha256 "f6e21e00d78379ede72596ee6cd663fda7249a11c73b62f677f49201a1d0731c"
    end

    on_intel do
      url "https://github.com/Open4rena/o4-releases/releases/download/v0.5.40/o4-linux-x86_64.tar.gz"
      sha256 "fb1fe07ec190adf40b3c009ea74c61d8820cf41c65d51eaa04d9b80e2fb8a218"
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
