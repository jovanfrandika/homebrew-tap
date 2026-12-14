class Irie < Formula
  desc "Spotify client for the terminal: play, visualize, browse, queue and lyrics"
  homepage "https://github.com/jovanfrandika/irie"
  license "MIT"

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/jovanfrandika/irie/releases/download/v0.4.0/irie-v0.4.0-aarch64-apple-darwin.tar.gz"
      sha256 "025aab8051046a44cd3ce5b6f7417b3077fcfce1e33032762bdab736d4c25ff7"
    end
    on_intel do
      url "https://github.com/jovanfrandika/irie/releases/download/v0.4.0/irie-v0.4.0-x86_64-apple-darwin.tar.gz"
      sha256 "97c5f2c591b0c74d99999e8b69a38c5fd388eb9d794244d10e42602fc951d565"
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
