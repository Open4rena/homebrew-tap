class O4 < Formula
  desc "Multi-provider agentic coding assistant for the terminal"
  homepage "https://github.com/Open4rena/o4-releases"
  # macOS releases ship for Apple Silicon only. Homebrew needs a URL on
  # every platform it loads the formula on, so the Apple Silicon build is
  # the unconditional default and each Linux platform overrides it; the
  # arch requirement is what stops an install on an Intel Mac.
  url "https://github.com/Open4rena/o4-releases/releases/download/v0.4.79/o4-macos-arm64.tar.gz"
  sha256 "7cacf8dfc9327c0ca17bdf5d455fc37a9952ac5c2a5a5ba77557893fafaf607d"
  # Proprietary: distributed under the EULA in the releases repository.
  license :cannot_represent

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/Open4rena/o4-releases/releases/download/v0.4.79/o4-linux-arm64.tar.gz"
      sha256 "0bb03efd0555989d779ed0b5026d74eb811f0caa2f479d57f9d46bf5c949ecbe"
    end

    on_intel do
      url "https://github.com/Open4rena/o4-releases/releases/download/v0.4.79/o4-linux-x86_64.tar.gz"
      sha256 "355ae76a927c0e2aa8486dbe8650a51cf4ddfc4fc8ef5f187bb8ad0c3ee8ebf8"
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
