class Irie < Formula
  desc "Spotify client for the terminal: play, visualize, browse, queue and Jam"
  homepage "https://github.com/jovanfrandika/irie"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/jovanfrandika/irie/releases/download/v0.3.5/irie-v0.3.5-aarch64-apple-darwin.tar.gz"
      sha256 "fa5cd728db2f8ea341c002cec22a0973df26ffdf6f965a54b8fe836f8897f7f9"
    end
    on_intel do
      url "https://github.com/jovanfrandika/irie/releases/download/v0.3.5/irie-v0.3.5-x86_64-apple-darwin.tar.gz"
      sha256 "8c0dd11f94480d965181339dfe991b83e2c6788521db0de801a54fdb82005af7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jovanfrandika/irie/releases/download/v0.3.5/irie-v0.3.5-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "784eee89708fb736b44a042df972416ae2e6e045e52c6ee3c6063e7dc9b0e3a2"
    end
    on_intel do
      url "https://github.com/jovanfrandika/irie/releases/download/v0.3.5/irie-v0.3.5-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4008f69b001a8f06ac35632a4e98fc7c31e29ba390f1e609941532180039c6c7"
    end
  end

  def install
    bin.install "irie"
    pkgshare.install "config.example.toml"
  end

  def caveats
    <<~EOS
      irie needs a Spotify Premium account. Run `irie` and log in through your browser.
      An example config is at:
        #{opt_pkgshare}/config.example.toml
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/irie --version")
  end
end
