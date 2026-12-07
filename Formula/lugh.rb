class Lugh < Formula
  desc "LinkedIn from the terminal: multiple accounts, jobs, resume, profile, messages"
  homepage "https://github.com/jovanfrandika/lugh"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/jovanfrandika/lugh/releases/download/v0.5.0/lugh-v0.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "756fd0f36c1b9132757c99a96778d13d9cad67d0068c3bdf8d4f305badd8bdd8"
    end
    on_intel do
      url "https://github.com/jovanfrandika/lugh/releases/download/v0.5.0/lugh-v0.5.0-x86_64-apple-darwin.tar.gz"
      sha256 "d2c4128e107014d2f82f6ceaa904e6e46790d0b912f96f67dd97de82784de501"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jovanfrandika/lugh/releases/download/v0.5.0/lugh-v0.5.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "07c5e1031f108696cbea83b48eb0452dd3a58f28ed021604f2872b21e9ee19d9"
    end
    on_intel do
      url "https://github.com/jovanfrandika/lugh/releases/download/v0.5.0/lugh-v0.5.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1a8f1f7988c2a257e7b6d6049db894abd78ab226b0af66e1b1cd0721654a0a00"
    end
  end

  def install
    bin.install "lugh"
  end

  def caveats
    <<~EOS
      Job search works right away. For everything else, sign in a profile:
        lugh profile add <name>
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lugh --version")
  end
end
