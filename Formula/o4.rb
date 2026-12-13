class O4 < Formula
  desc "Multi-provider agentic coding assistant for the terminal"
  homepage "https://github.com/Open4rena/o4-releases"
  # macOS releases ship for Apple Silicon only. Homebrew needs a URL on
  # every platform it loads the formula on, so the Apple Silicon build is
  # the unconditional default and each Linux platform overrides it; the
  # arch requirement is what stops an install on an Intel Mac.
  url "https://github.com/Open4rena/o4-releases/releases/download/v0.5.33/o4-macos-arm64.tar.gz"
  sha256 "ffffbc1820107629dad6172acbe9bb6de7a442cb27c0a57820c912a390d73820"
  # Proprietary: distributed under the EULA in the releases repository.
  license :cannot_represent

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/Open4rena/o4-releases/releases/download/v0.5.33/o4-linux-arm64.tar.gz"
      sha256 "db5af8cacd5cf0a2abc0dc76fac10ca9fe9746660e41892569a6b024a01ef858"
    end

    on_intel do
      url "https://github.com/Open4rena/o4-releases/releases/download/v0.5.33/o4-linux-x86_64.tar.gz"
      sha256 "e8dee06f4766124c1446e041e8c1cba98282bf22321c96628e52626586010c5f"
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
