class Irie < Formula
  desc "Spotify client for the terminal: play, visualize, browse, queue and lyrics"
  homepage "https://github.com/jovanfrandika/irie"
  license "MIT"

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/jovanfrandika/irie/releases/download/v0.10.0/irie-v0.10.0-aarch64-apple-darwin.tar.gz"
      sha256 "489dc47ed21c9c16eea3b99f9d087d19f77893967064715c09c3a130f525a5cb"
    end
    on_intel do
      url "https://github.com/jovanfrandika/irie/releases/download/v0.10.0/irie-v0.10.0-x86_64-apple-darwin.tar.gz"
      sha256 "7565010a7903b9f4479966d99c00cb4579cad41f43e37c44db366f23dffd2813"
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
