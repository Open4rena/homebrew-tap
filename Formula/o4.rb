class O4 < Formula
  desc "Multi-provider agentic coding assistant for the terminal"
  homepage "https://github.com/Open4rena/o4-releases"
  # macOS releases ship for Apple Silicon only. Homebrew needs a URL on
  # every platform it loads the formula on, so the Apple Silicon build is
  # the unconditional default and each Linux platform overrides it; the
  # arch requirement is what stops an install on an Intel Mac.
  url "https://github.com/Open4rena/o4-releases/releases/download/v0.5.41/o4-macos-arm64.tar.gz"
  sha256 "dc15274095d6e6f2a501fe0b94689d8a20cd2e933f4e704432e8930e60d44af7"
  # Proprietary: distributed under the EULA in the releases repository.
  license :cannot_represent

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/Open4rena/o4-releases/releases/download/v0.5.41/o4-linux-arm64.tar.gz"
      sha256 "1e4ce892a231d9b7b878440c59e33210eeba31983ad9310addfb933bae4cf7c0"
    end

    on_intel do
      url "https://github.com/Open4rena/o4-releases/releases/download/v0.5.41/o4-linux-x86_64.tar.gz"
      sha256 "6638558308886d2535d633bd303577e283b9f8488aa9522ddf4709281feb4c8f"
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
