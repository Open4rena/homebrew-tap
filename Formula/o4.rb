class O4 < Formula
  desc "Multi-provider agentic coding assistant for the terminal"
  homepage "https://github.com/Open4rena/o4-releases"
  # macOS releases ship for Apple Silicon only. Homebrew needs a URL on
  # every platform it loads the formula on, so the Apple Silicon build is
  # the unconditional default and each Linux platform overrides it; the
  # arch requirement is what stops an install on an Intel Mac.
  url "https://github.com/Open4rena/o4-releases/releases/download/v0.5.35/o4-macos-arm64.tar.gz"
  sha256 "0a9e5fb48ee62fd43c18227d531c925e99c489e799c9cbd91d4e7a49106f5201"
  # Proprietary: distributed under the EULA in the releases repository.
  license :cannot_represent

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/Open4rena/o4-releases/releases/download/v0.5.35/o4-linux-arm64.tar.gz"
      sha256 "553837559bcaf01a54254ec39368115584ccb0d0b998812cdb60cd005c9200f4"
    end

    on_intel do
      url "https://github.com/Open4rena/o4-releases/releases/download/v0.5.35/o4-linux-x86_64.tar.gz"
      sha256 "225a3c9fa560252aac2efb87fbb84136a66dcb44e6156657b1547513e87f6567"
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
