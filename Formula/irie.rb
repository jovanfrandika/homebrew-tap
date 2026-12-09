class Irie < Formula
  desc "Spotify client for the terminal: play, visualize, browse, queue and Jam"
  homepage "https://github.com/jovanfrandika/irie"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/jovanfrandika/irie/releases/download/v0.3.6/irie-v0.3.6-aarch64-apple-darwin.tar.gz"
      sha256 "d214082a35042d6a45a17d29629c6fa17fbf71f64607b4984bc89ca252ad31cd"
    end
    on_intel do
      url "https://github.com/jovanfrandika/irie/releases/download/v0.3.6/irie-v0.3.6-x86_64-apple-darwin.tar.gz"
      sha256 "a0f849d8aa2a687a13d25566853ffe91e473042970853aae50d811ee07d7242b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jovanfrandika/irie/releases/download/v0.3.6/irie-v0.3.6-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b61beef560ddda8b8a4e1d5c7210ef1cd19894ef2a06a4fac45e42daa4f3b1f6"
    end
    on_intel do
      url "https://github.com/jovanfrandika/irie/releases/download/v0.3.6/irie-v0.3.6-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2181207530ccbceee9a45b6f813ab2329079ecfb40ea827dacca96806084aa54"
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
