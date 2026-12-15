class Irie < Formula
  desc "Spotify client for the terminal: play, visualize, browse, queue and lyrics"
  homepage "https://github.com/jovanfrandika/irie"
  license "MIT"

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/jovanfrandika/irie/releases/download/v0.5.0/irie-v0.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "dce12570e38019670ac6f7a900b9b66f6eb4d3d73cc5f9797a2aac9015f0b71b"
    end
    on_intel do
      url "https://github.com/jovanfrandika/irie/releases/download/v0.5.0/irie-v0.5.0-x86_64-apple-darwin.tar.gz"
      sha256 "4412f02b490301423546d7ab94177d61795e5f6383e587df6785b6ccc59aa535"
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
