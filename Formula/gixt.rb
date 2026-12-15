class Gixt < Formula
  desc "Command-line tool for working with GitHub Gists"
  homepage "https://github.com/leolaurindo/gixt"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/leolaurindo/gixt/releases/download/v0.6.1/gixt_v0.6.1_darwin_arm64.tar.gz"
      sha256 "5a45e7c58393e12fc0c8a6aae114fdcd301f2b6592945adab2acc7ad0bc462d1"
    end

    on_intel do
      url "https://github.com/leolaurindo/gixt/releases/download/v0.6.1/gixt_v0.6.1_darwin_amd64.tar.gz"
      sha256 "b3ccab7cc0a774ed9984eb09c40afb91ae09f86ebfc017ad7c37758e9fc0e38f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/leolaurindo/gixt/releases/download/v0.6.1/gixt_v0.6.1_linux_arm64.tar.gz"
      sha256 "cbf0804027634c02006ce6aa5d7bd8cc5dcd699baa6306f79f51f59e6631a6bd"
    end

    on_intel do
      url "https://github.com/leolaurindo/gixt/releases/download/v0.6.1/gixt_v0.6.1_linux_amd64.tar.gz"
      sha256 "936560800aa09526996641bd27b73d4f71894d62b64eee8b33aa8b184ab54dea"
    end
  end

  def install
    bin.install "gixt"
    chmod 0555, bin/"gixt"
  end

  def caveats
    <<~EOS
      If you use the gixt agent skill, update it with:
        mkdir -p ~/.agents/skills/gixt && gixt self skill > ~/.agents/skills/gixt/SKILL.md
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gixt --version")
  end
end
