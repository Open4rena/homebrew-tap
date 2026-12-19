class O4 < Formula
  desc "Multi-provider agentic coding assistant for the terminal"
  homepage "https://github.com/Open4rena/o4-releases"
  # macOS releases ship for Apple Silicon only. Homebrew needs a URL on
  # every platform it loads the formula on, so the Apple Silicon build is
  # the unconditional default and each Linux platform overrides it; the
  # arch requirement is what stops an install on an Intel Mac.
  url "https://github.com/Open4rena/o4-releases/releases/download/v0.5.45/o4-macos-arm64.tar.gz"
  sha256 "47b82c88098a4f34061e354eacbeca47942f2bf100942876cf9bd9863ad48428"
  # Proprietary: distributed under the EULA in the releases repository.
  license :cannot_represent

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/Open4rena/o4-releases/releases/download/v0.5.45/o4-linux-arm64.tar.gz"
      sha256 "d764ff878ca40baa54c36816eb8daf9a31d5911eb6efa2f520ce16bc1c459735"
    end

    on_intel do
      url "https://github.com/Open4rena/o4-releases/releases/download/v0.5.45/o4-linux-x86_64.tar.gz"
      sha256 "77ecd60db1e997bcad57397e1ab9ff0019c50b52a1215fd11f038210b5fe2961"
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
