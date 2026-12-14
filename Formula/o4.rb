class O4 < Formula
  desc "Multi-provider agentic coding assistant for the terminal"
  homepage "https://github.com/Open4rena/o4-releases"
  # macOS releases ship for Apple Silicon only. Homebrew needs a URL on
  # every platform it loads the formula on, so the Apple Silicon build is
  # the unconditional default and each Linux platform overrides it; the
  # arch requirement is what stops an install on an Intel Mac.
  url "https://github.com/Open4rena/o4-releases/releases/download/v0.5.36/o4-macos-arm64.tar.gz"
  sha256 "75cabea286cbe30c4744fc05a70828fe9f95f3a04af17b96fefe3650431bf862"
  # Proprietary: distributed under the EULA in the releases repository.
  license :cannot_represent

  on_macos do
    depends_on arch: :arm64
  end

  on_linux do
    on_arm do
      url "https://github.com/Open4rena/o4-releases/releases/download/v0.5.36/o4-linux-arm64.tar.gz"
      sha256 "db435bec3f5dc6798c5fa7d6a27d8e7904dd1df126ab062a80b340b358f79ff2"
    end

    on_intel do
      url "https://github.com/Open4rena/o4-releases/releases/download/v0.5.36/o4-linux-x86_64.tar.gz"
      sha256 "b849176131530ae4049aef91cb4a6c0fec9b297a08632305069692b23ccb09bd"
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
