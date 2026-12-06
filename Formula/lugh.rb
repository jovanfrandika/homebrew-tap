class Lugh < Formula
  desc "LinkedIn from the terminal: multiple accounts, jobs, resume, profile, messages"
  homepage "https://github.com/jovanfrandika/lugh"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/jovanfrandika/lugh/releases/download/v0.4.0/lugh-v0.4.0-aarch64-apple-darwin.tar.gz"
      sha256 "70b3a99054195aeffc21be2604cbcf0db57d94d22c3a2061419485c4be11f795"
    end
    on_intel do
      url "https://github.com/jovanfrandika/lugh/releases/download/v0.4.0/lugh-v0.4.0-x86_64-apple-darwin.tar.gz"
      sha256 "68f58aa7af887e0a014c2c473dbfdd504a3bc074fcebb8ea9d3fc03bae24d99d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jovanfrandika/lugh/releases/download/v0.4.0/lugh-v0.4.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4a52fdf8ecf0804efa7f5180f9e5e39a55051f0b57c355eb61a2d8b2503f8116"
    end
    on_intel do
      url "https://github.com/jovanfrandika/lugh/releases/download/v0.4.0/lugh-v0.4.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b1f990d19c3638dc23529b0a9305b5765202aca028134854c5f573b1400641bf"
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
