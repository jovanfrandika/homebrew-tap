class Irie < Formula
  desc "Spotify client for the terminal: play, visualize, browse, queue and lyrics"
  homepage "https://github.com/jovanfrandika/irie"
  license "MIT"

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/jovanfrandika/irie/releases/download/v0.6.1/irie-v0.6.1-aarch64-apple-darwin.tar.gz"
      sha256 "e3717eab93a138658bd4db4e77168c6860aced4e6f67955291c66aed1ff4d494"
    end
    on_intel do
      url "https://github.com/jovanfrandika/irie/releases/download/v0.6.1/irie-v0.6.1-x86_64-apple-darwin.tar.gz"
      sha256 "4a14cdd40e3ba38ca4b76a91cb8686369678eeef516ad35ae894fd7410690764"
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
