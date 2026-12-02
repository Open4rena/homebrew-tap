class O4 < Formula
  desc "Multi-provider agentic coding assistant for the terminal"
  homepage "https://github.com/Open4rena/o4-releases"
  # macOS releases ship for Apple Silicon only. Homebrew needs a URL on
  # every platform it loads the formula on, so the Apple Silicon build is
  # the unconditional default and each Linux platform overrides it; the
  # arch requirement is what stops an install on an Intel Mac.
  url "https://github.com/Open4rena/o4-releases/releases/download/v0.4.78/o4-macos-arm64.tar.gz"
  sha256 "03e31e10b25294e3b1a092037e675130fae1eec522049cffe9764fd5cf6e9215"
  # Proprietary: distributed under the EULA in the releases repository.
  license :cannot_represent

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/Open4rena/o4-releases/releases/download/v0.4.78/o4-linux-arm64.tar.gz"
      sha256 "923de90e4215da731497684e10af0c33322efeffca3766b26fefbb9dc1c7e2cf"
    end

    on_intel do
      url "https://github.com/Open4rena/o4-releases/releases/download/v0.4.78/o4-linux-x86_64.tar.gz"
      sha256 "a50c20a0a367751b8fd10d19a6e3477deb493a81cf04c198ba6a9c00440388bf"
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
