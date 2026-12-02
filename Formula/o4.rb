class O4 < Formula
  desc "Multi-provider agentic coding assistant for the terminal"
  homepage "https://github.com/Open4rena/o4-releases"
  # macOS releases ship for Apple Silicon only. Homebrew needs a URL on
  # every platform it loads the formula on, so the Apple Silicon build is
  # the unconditional default and each Linux platform overrides it; the
  # arch requirement is what stops an install on an Intel Mac.
  url "https://github.com/Open4rena/o4-releases/releases/download/v0.4.76/o4-macos-arm64.tar.gz"
  sha256 "1dc87da31fece00f14c347aa4d47c79a36dec926b060066c92d9d41f127a94e3"
  # Proprietary: distributed under the EULA in the releases repository.
  license :cannot_represent

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/Open4rena/o4-releases/releases/download/v0.4.76/o4-linux-arm64.tar.gz"
      sha256 "952d2b4d9025b35cfc82a04b5f8ee25de294095da5452101d13ae39942994baf"
    end

    on_intel do
      url "https://github.com/Open4rena/o4-releases/releases/download/v0.4.76/o4-linux-x86_64.tar.gz"
      sha256 "a05046f915cd304541507b109552a52266a83e2e4219d76dc5a6006ca5450297"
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
