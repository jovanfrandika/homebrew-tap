class Lugh < Formula
  desc "LinkedIn from the terminal: multiple accounts, jobs, resume, profile, messages"
  homepage "https://github.com/jovanfrandika/lugh"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/jovanfrandika/lugh/releases/download/v0.3.0/lugh-v0.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "047146db007c0dcbf0b2f4cf96fd2cf4cf4ffc3e742f0eccc0e45c51f3fdb93a"
    end
    on_intel do
      url "https://github.com/jovanfrandika/lugh/releases/download/v0.3.0/lugh-v0.3.0-x86_64-apple-darwin.tar.gz"
      sha256 "975beb7c9bb0078072abe29ae9fb190107c6aef8a296d9e746024ed13a80e476"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jovanfrandika/lugh/releases/download/v0.3.0/lugh-v0.3.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0be92c2bcfcc392fdb67af4b612ddaca740f76bd363c59cd14398477bbb6d7d3"
    end
    on_intel do
      url "https://github.com/jovanfrandika/lugh/releases/download/v0.3.0/lugh-v0.3.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "246899ef784b75eddb01edfdd83688eb4a8a98b02a0b716e41307d17f4acddd4"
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
