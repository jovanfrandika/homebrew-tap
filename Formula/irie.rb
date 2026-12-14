class Irie < Formula
  desc "Spotify client for the terminal: play, visualize, browse, queue and lyrics"
  homepage "https://github.com/jovanfrandika/irie"
  license "MIT"

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/jovanfrandika/irie/releases/download/v0.4.1/irie-v0.4.1-aarch64-apple-darwin.tar.gz"
      sha256 "27ab47501e503539a24c20dadd67a4c8a8f6c48049ffe5a486c6b64535ef87f0"
    end
    on_intel do
      url "https://github.com/jovanfrandika/irie/releases/download/v0.4.1/irie-v0.4.1-x86_64-apple-darwin.tar.gz"
      sha256 "48eb9456a7fd688226d32166e04606b683db9d88459dd4917af4848e7b4a8ede"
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
