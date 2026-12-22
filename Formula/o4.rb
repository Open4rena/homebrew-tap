class O4 < Formula
  desc "Multi-provider agentic coding assistant for the terminal"
  homepage "https://github.com/Open4rena/o4-releases"
  # macOS releases ship for Apple Silicon only. Homebrew needs a URL on
  # every platform it loads the formula on, so the Apple Silicon build is
  # the unconditional default and each Linux platform overrides it; the
  # arch requirement is what stops an install on an Intel Mac.
  url "https://github.com/Open4rena/o4-releases/releases/download/v0.5.47/o4-macos-arm64.tar.gz"
  sha256 "7986eaa1ffcc4efd0860ff071f9d81707caba15cc89592a45001e2ffdc419087"
  # Proprietary: distributed under the EULA in the releases repository.
  license :cannot_represent

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/Open4rena/o4-releases/releases/download/v0.5.47/o4-linux-arm64.tar.gz"
      sha256 "e24e57466d970d891e4e587c67954991b42663765281f6b15ff7bbe0c6c1a991"
    end

    on_intel do
      url "https://github.com/Open4rena/o4-releases/releases/download/v0.5.47/o4-linux-x86_64.tar.gz"
      sha256 "f9f0e3af5c3dd55dfc473963e4f5c02a1adb4b83ebb74ca8fd6e7a6ed2f00e89"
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
