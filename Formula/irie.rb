class Irie < Formula
  desc "Spotify client for the terminal: play, visualize, browse, queue and lyrics"
  homepage "https://github.com/jovanfrandika/irie"
  license "MIT"

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/jovanfrandika/irie/releases/download/v0.12.2/irie-v0.12.2-aarch64-apple-darwin.tar.gz"
      sha256 "b0bfc507fc90ed55380c1b5aef244a3745c550b48f2c0bbe58965b16fc95c037"
    end
    on_intel do
      url "https://github.com/jovanfrandika/irie/releases/download/v0.12.2/irie-v0.12.2-x86_64-apple-darwin.tar.gz"
      sha256 "e453f1fe2406cd55b6d403749fe0403ebffd9b2d6e26b79bd083cf1705412fe3"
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
