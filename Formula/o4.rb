class O4 < Formula
  desc "Multi-provider agentic coding assistant for the terminal"
  homepage "https://github.com/Open4rena/o4-releases"
  # macOS releases ship for Apple Silicon only. Homebrew needs a URL on
  # every platform it loads the formula on, so the Apple Silicon build is
  # the unconditional default and each Linux platform overrides it; the
  # arch requirement is what stops an install on an Intel Mac.
  url "https://github.com/Open4rena/o4-releases/releases/download/v0.5.44/o4-macos-arm64.tar.gz"
  sha256 "7886487e0d60bef6a843d57a580d073f7dc19b75f2c136abedcf9a1e7278f069"
  # Proprietary: distributed under the EULA in the releases repository.
  license :cannot_represent

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/Open4rena/o4-releases/releases/download/v0.5.44/o4-linux-arm64.tar.gz"
      sha256 "8c1c6a3f2026f33f35a36d5f4e71df656e400118b675b74f29181bd41cc77a1d"
    end

    on_intel do
      url "https://github.com/Open4rena/o4-releases/releases/download/v0.5.44/o4-linux-x86_64.tar.gz"
      sha256 "c142fe7cea82c3adbe6f24dc190df7e4debe495afccd7f4bce3c81d19dbb3e25"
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
