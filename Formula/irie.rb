class Irie < Formula
  desc "Spotify client for the terminal: play, visualize, browse, queue and lyrics"
  homepage "https://github.com/jovanfrandika/irie"
  license "MIT"

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/jovanfrandika/irie/releases/download/v0.6.0/irie-v0.6.0-aarch64-apple-darwin.tar.gz"
      sha256 "7eb41b21b3d05f48233b38db3d89ffc154c6c14bebef098687fd3cc13def9bcd"
    end
    on_intel do
      url "https://github.com/jovanfrandika/irie/releases/download/v0.6.0/irie-v0.6.0-x86_64-apple-darwin.tar.gz"
      sha256 "9f922a50ad163a4ad0ba11bcd638ac1e6cfdf255de075d3afbef4e46ad5863e8"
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
