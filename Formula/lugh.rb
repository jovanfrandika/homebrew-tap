class Lugh < Formula
  desc "LinkedIn from the terminal: multiple accounts, jobs, resume, profile, messages"
  homepage "https://github.com/jovanfrandika/lugh"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/jovanfrandika/lugh/releases/download/v0.6.0/lugh-v0.6.0-aarch64-apple-darwin.tar.gz"
      sha256 "d66f6787bff13f6136ee85e29b72a6052127a800d834ff51ffcc191998ab712a"
    end
    on_intel do
      url "https://github.com/jovanfrandika/lugh/releases/download/v0.6.0/lugh-v0.6.0-x86_64-apple-darwin.tar.gz"
      sha256 "4449c037e2d2ba80284ffd3642a6b8ae4711af3220b955a1bfba7baa8f51b0e4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jovanfrandika/lugh/releases/download/v0.6.0/lugh-v0.6.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ab0cee7b8b1ad6d4558ad6f4ebf9f49bf0453bbbdec616f747316d5ed3064f0b"
    end
    on_intel do
      url "https://github.com/jovanfrandika/lugh/releases/download/v0.6.0/lugh-v0.6.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f30ac1f1e80889c6a78251fe98f5f94ba9484328b277c72e7fe639f24414c9bf"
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
