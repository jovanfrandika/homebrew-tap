class Irie < Formula
  desc "Spotify client for the terminal: play, visualize, browse, queue and lyrics"
  homepage "https://github.com/jovanfrandika/irie"
  license "MIT"

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/jovanfrandika/irie/releases/download/v0.11.0/irie-v0.11.0-aarch64-apple-darwin.tar.gz"
      sha256 "b18c05ebfb816e42ae0948d0febc9f5ce0f3147f71f7eae1fee9842c9c19471d"
    end
    on_intel do
      url "https://github.com/jovanfrandika/irie/releases/download/v0.11.0/irie-v0.11.0-x86_64-apple-darwin.tar.gz"
      sha256 "bfbcba2cbfeb73bc654a50d64d22c48118d0617863de13e1569bea7e02aab7ee"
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
