class Irie < Formula
  desc "Spotify client for the terminal: play, visualize, browse, queue and lyrics"
  homepage "https://github.com/jovanfrandika/irie"
  license "MIT"

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/jovanfrandika/irie/releases/download/v0.8.1/irie-v0.8.1-aarch64-apple-darwin.tar.gz"
      sha256 "ceefe37b573c990ff4833ade0743b3fe4a1ffb96cef6c48443fcc5b0d0dc1e27"
    end
    on_intel do
      url "https://github.com/jovanfrandika/irie/releases/download/v0.8.1/irie-v0.8.1-x86_64-apple-darwin.tar.gz"
      sha256 "ec47444c5bb03d8d51bd9f83e53d3b29c2da33ca39c1cff4a0eace6c105f552a"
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
