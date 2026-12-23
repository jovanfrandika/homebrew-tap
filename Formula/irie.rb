class Irie < Formula
  desc "Spotify client for the terminal: play, visualize, browse, queue and lyrics"
  homepage "https://github.com/jovanfrandika/irie"
  license "MIT"

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/jovanfrandika/irie/releases/download/v0.9.0/irie-v0.9.0-aarch64-apple-darwin.tar.gz"
      sha256 "33ecc07288095b04ca1043ecdc745219dc20d66a5e39ab109b5713519c69008d"
    end
    on_intel do
      url "https://github.com/jovanfrandika/irie/releases/download/v0.9.0/irie-v0.9.0-x86_64-apple-darwin.tar.gz"
      sha256 "f001064a0a139ae4c14865d28bc7c625dfa7d095a9a1b3661da5edfc55d5bca9"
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
