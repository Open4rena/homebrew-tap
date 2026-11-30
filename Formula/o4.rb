class O4 < Formula
  desc "Multi-provider agentic coding assistant for the terminal"
  homepage "https://github.com/Open4rena/o4-releases"
  # macOS releases ship for Apple Silicon only. Homebrew needs a URL on
  # every platform it loads the formula on, so the Apple Silicon build is
  # the unconditional default and each Linux platform overrides it; the
  # arch requirement is what stops an install on an Intel Mac.
  url "https://github.com/Open4rena/o4-releases/releases/download/v0.4.69/o4-macos-arm64.tar.gz"
  sha256 "403220a6b0e517f8e7f30666bcb792f21285da57faddcf38ed263224f9aec72e"
  # Proprietary: distributed under the EULA in the releases repository.
  license :cannot_represent

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/Open4rena/o4-releases/releases/download/v0.4.69/o4-linux-arm64.tar.gz"
      sha256 "9c39d295b745f960e80c80b513f910f63b0c500457f0610f71aa32a23b06cc59"
    end

    on_intel do
      url "https://github.com/Open4rena/o4-releases/releases/download/v0.4.69/o4-linux-x86_64.tar.gz"
      sha256 "7a0d6e836148638d3117a5659738c6c0423ff09806f99f3845c7214e27e6f038"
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
