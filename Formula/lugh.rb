class Lugh < Formula
  desc "LinkedIn from the terminal: multiple accounts, jobs, resume, profile, messages"
  homepage "https://github.com/jovanfrandika/lugh"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/jovanfrandika/lugh/releases/download/v0.6.1/lugh-v0.6.1-aarch64-apple-darwin.tar.gz"
      sha256 "fca66f8207cfacd595af1b12462c09c7273e07a46c1865c658fa33cef65f1c61"
    end
    on_intel do
      url "https://github.com/jovanfrandika/lugh/releases/download/v0.6.1/lugh-v0.6.1-x86_64-apple-darwin.tar.gz"
      sha256 "58022905fff0ec2b919b96fc34ee1756cd48546b2c8fc07e475b500982b1a3da"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jovanfrandika/lugh/releases/download/v0.6.1/lugh-v0.6.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "06679a688b3f7a4af9f8e229972856e7d9028703a3127ae055eb98fc37a10784"
    end
    on_intel do
      url "https://github.com/jovanfrandika/lugh/releases/download/v0.6.1/lugh-v0.6.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f9b6394133270789e414c035447e0d337bc8ef3343cbe4009759eefe576bf5f0"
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
