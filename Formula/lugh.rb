class Lugh < Formula
  desc "LinkedIn from the terminal: multiple accounts, jobs, resume, profile, messages"
  homepage "https://github.com/jovanfrandika/lugh"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/jovanfrandika/lugh/releases/download/v0.1.0/lugh-v0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "c97baba9ed74a5b23e917f1b748842fcc46430fc1b18e5d8012226a717ca53b4"
    end
    on_intel do
      url "https://github.com/jovanfrandika/lugh/releases/download/v0.1.0/lugh-v0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "024a83f578d218e794db915e84ccbef5080d3566f5d81d84cd5131cd8d8e128b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jovanfrandika/lugh/releases/download/v0.1.0/lugh-v0.1.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "442fb58015d6673dd432723bd9b87f33ed9e21d961754038edce309ac902bb1f"
    end
    on_intel do
      url "https://github.com/jovanfrandika/lugh/releases/download/v0.1.0/lugh-v0.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c8949e4ed090e5d2bd454cbe206018c34f25f965308e3c0cc7b9591ea21f39ba"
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
