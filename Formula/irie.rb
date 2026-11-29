class Irie < Formula
  desc "Spotify client for the terminal: play, visualize, browse, queue and Jam"
  homepage "https://github.com/jovanfrandika/irie"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/jovanfrandika/irie/releases/download/v0.3.1/irie-v0.3.1-aarch64-apple-darwin.tar.gz"
      sha256 "5e907453b57ce7de4c90fc80645fb937a3382c1e1bb2e89d6f9c40da1b112c48"
    end
    on_intel do
      url "https://github.com/jovanfrandika/irie/releases/download/v0.3.1/irie-v0.3.1-x86_64-apple-darwin.tar.gz"
      sha256 "97cc65afc12794d043224203b4950598a8f0ae05693d2025ff9b7cdd0c2af8bd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jovanfrandika/irie/releases/download/v0.3.1/irie-v0.3.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6e60fa386c14fce95a6bba572d53daf7635fc4233b9a03eef36971eb284ca3e6"
    end
    on_intel do
      url "https://github.com/jovanfrandika/irie/releases/download/v0.3.1/irie-v0.3.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "475baf8eee8dbadb0094a99850d8dca39fbbef2dbf9139776dac21be23aed10b"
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
