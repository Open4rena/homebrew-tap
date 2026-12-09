class O4 < Formula
  desc "Multi-provider agentic coding assistant for the terminal"
  homepage "https://github.com/Open4rena/o4-releases"
  # macOS releases ship for Apple Silicon only. Homebrew needs a URL on
  # every platform it loads the formula on, so the Apple Silicon build is
  # the unconditional default and each Linux platform overrides it; the
  # arch requirement is what stops an install on an Intel Mac.
  url "https://github.com/Open4rena/o4-releases/releases/download/v0.5.30/o4-macos-arm64.tar.gz"
  sha256 "ac6b548d788aefb99bd9c8acab5f8c93e6b085112966011f611b798b59957f3d"
  # Proprietary: distributed under the EULA in the releases repository.
  license :cannot_represent

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/Open4rena/o4-releases/releases/download/v0.5.30/o4-linux-arm64.tar.gz"
      sha256 "d7432d8e1c8644ec2a99ea8cba59caaa2676ba285c9c3db75465e5398c6e3c34"
    end

    on_intel do
      url "https://github.com/Open4rena/o4-releases/releases/download/v0.5.30/o4-linux-x86_64.tar.gz"
      sha256 "f413c48395b3b532f9c4a75d58fc6dfbfb430798b37fbec96bc3bdf8d0f7ae8e"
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
