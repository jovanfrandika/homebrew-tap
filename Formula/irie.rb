class Irie < Formula
  desc "Spotify client for the terminal: play, visualize, browse, queue and lyrics"
  homepage "https://github.com/jovanfrandika/irie"
  license "MIT"

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/jovanfrandika/irie/releases/download/v0.7.0/irie-v0.7.0-aarch64-apple-darwin.tar.gz"
      sha256 "428e344ee712a3b7ad2b5fd655f5c2b6f3e91e4985352c78b0b61ea83f69f4fe"
    end
    on_intel do
      url "https://github.com/jovanfrandika/irie/releases/download/v0.7.0/irie-v0.7.0-x86_64-apple-darwin.tar.gz"
      sha256 "1553c11b649356a5052ddf60a924aa103604d30f335af748701c2f1f07ef3bcf"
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
