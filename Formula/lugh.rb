class Lugh < Formula
  desc "LinkedIn from the terminal: multiple accounts, jobs, resume, profile, messages"
  homepage "https://github.com/jovanfrandika/lugh"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/jovanfrandika/lugh/releases/download/v0.2.0/lugh-v0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "7e3dcb1aabcafb2288e43d00a139b3a7294280e98a392b65e3b5f611aabb0b85"
    end
    on_intel do
      url "https://github.com/jovanfrandika/lugh/releases/download/v0.2.0/lugh-v0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "ba4648889c077de7912d083fb3d53086331c94996c32f1fb001df09ae5885bb0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jovanfrandika/lugh/releases/download/v0.2.0/lugh-v0.2.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5b6ba3618809dc1ac7de8dab12dfe5c7cc3e1d2f86cf07e5376d73cebfbe7814"
    end
    on_intel do
      url "https://github.com/jovanfrandika/lugh/releases/download/v0.2.0/lugh-v0.2.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "af6347c331f830f3c456f532207503c01000b1e15b20e6f97714d8fa89878529"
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
