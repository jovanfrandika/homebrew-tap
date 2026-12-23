class Lugh < Formula
  desc "LinkedIn from the terminal: multiple accounts, jobs, resume, profile, messages"
  homepage "https://github.com/jovanfrandika/lugh"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/jovanfrandika/lugh/releases/download/v0.7.0/lugh-v0.7.0-aarch64-apple-darwin.tar.gz"
      sha256 "d8d22c7273602d5a2c7b3cb97235887dee34f05963803fd93d4dd57ddfd96139"
    end
    on_intel do
      url "https://github.com/jovanfrandika/lugh/releases/download/v0.7.0/lugh-v0.7.0-x86_64-apple-darwin.tar.gz"
      sha256 "5d333e36accd2d388a50ad2aaeb2048dd389a26691cd63ee5b0919d37a1a9952"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jovanfrandika/lugh/releases/download/v0.7.0/lugh-v0.7.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "50b994397ff294819392e3a7d358bedb75ea18011c9a2daa00239291d65359bd"
    end
    on_intel do
      url "https://github.com/jovanfrandika/lugh/releases/download/v0.7.0/lugh-v0.7.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5c8e2c7f47504dd867a23920c0e6ff443273363ffe921c7934ba90f2cdbb27b4"
    end
  end

  def install
    bin.install "lugh"
    generate_completions_from_executable(bin/"lugh", shell_parameter_format: :clap)
  end

  def caveats
    <<~EOS
      Job search works right away. For everything else, sign in a profile.
      On macOS, read it from your browser (it then refreshes itself):
        lugh profile add <name> --browser brave
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lugh --version")
  end
end
