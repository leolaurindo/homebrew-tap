class Gixt < Formula
  desc "Command-line tool for working with GitHub Gists"
  homepage "https://github.com/leolaurindo/gixt"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/leolaurindo/gixt/releases/download/v0.7.0/gixt_v0.7.0_darwin_arm64.tar.gz"
      sha256 "1b08d5b6201c1d729819806fa08768deca6a03c55ba0fd95e1a8bad16b2225b4"
    end

    on_intel do
      url "https://github.com/leolaurindo/gixt/releases/download/v0.7.0/gixt_v0.7.0_darwin_amd64.tar.gz"
      sha256 "5d13e979723763a69045d31aacb2da5f866bae29976598ec4577d4d97e5cb236"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/leolaurindo/gixt/releases/download/v0.7.0/gixt_v0.7.0_linux_arm64.tar.gz"
      sha256 "138f826e7faa95e53054e7c17322f64a7941a82208c114e0c100b305571977a6"
    end

    on_intel do
      url "https://github.com/leolaurindo/gixt/releases/download/v0.7.0/gixt_v0.7.0_linux_amd64.tar.gz"
      sha256 "7a5c234e2d7064c98f67860d058bcba88ffb2458eafacfde1098ab0b343514b7"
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
