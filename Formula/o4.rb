class O4 < Formula
  desc "Multi-provider agentic coding assistant for the terminal"
  homepage "https://github.com/Open4rena/o4-releases"
  # macOS releases ship for Apple Silicon only. Homebrew needs a URL on
  # every platform it loads the formula on, so the Apple Silicon build is
  # the unconditional default and each Linux platform overrides it; the
  # arch requirement is what stops an install on an Intel Mac.
  url "https://github.com/Open4rena/o4-releases/releases/download/v0.4.72/o4-macos-arm64.tar.gz"
  sha256 "834ffb5bf230e3aad59e5494b30d337c39a15715475a9d3017d0042068edf904"
  # Proprietary: distributed under the EULA in the releases repository.
  license :cannot_represent

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/Open4rena/o4-releases/releases/download/v0.4.72/o4-linux-arm64.tar.gz"
      sha256 "fc69729ebb4135c96495f313a8f8c56aa17ea926942b935823675c8c3aba1ad4"
    end

    on_intel do
      url "https://github.com/Open4rena/o4-releases/releases/download/v0.4.72/o4-linux-x86_64.tar.gz"
      sha256 "4482526849d644a8e63c62e35cf761c367a5f89d0eedf2751045961198fb3264"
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
