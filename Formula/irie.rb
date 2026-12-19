class Irie < Formula
  desc "Spotify client for the terminal: play, visualize, browse, queue and lyrics"
  homepage "https://github.com/jovanfrandika/irie"
  license "MIT"

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/jovanfrandika/irie/releases/download/v0.8.0/irie-v0.8.0-aarch64-apple-darwin.tar.gz"
      sha256 "bde950c1d6b33f54331c98b03bb7713077959361b6f21c3bf990ecdd7ef78420"
    end
    on_intel do
      url "https://github.com/jovanfrandika/irie/releases/download/v0.8.0/irie-v0.8.0-x86_64-apple-darwin.tar.gz"
      sha256 "6059739f7bc3b89f17ad3ad2e0e0e5bf050614389ef068af34dcb7bfedd5b8eb"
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
