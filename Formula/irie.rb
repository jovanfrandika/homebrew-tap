class Irie < Formula
  desc "Spotify client for the terminal: play, visualize, browse, queue and lyrics"
  homepage "https://github.com/jovanfrandika/irie"
  license "MIT"

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/jovanfrandika/irie/releases/download/v0.12.0/irie-v0.12.0-aarch64-apple-darwin.tar.gz"
      sha256 "076a8c5927d95baefa6382f5c7573edd869a4889451b85eb9f735a052457fb85"
    end
    on_intel do
      url "https://github.com/jovanfrandika/irie/releases/download/v0.12.0/irie-v0.12.0-x86_64-apple-darwin.tar.gz"
      sha256 "b4f43b8b38180b2b78146d0480910f38a3147d0c41c39656e92219e4f54e3380"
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
