class Irie < Formula
  desc "Spotify client for the terminal: play, visualize, browse, queue and Jam"
  homepage "https://github.com/jovanfrandika/irie"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/jovanfrandika/irie/releases/download/v0.3.3/irie-v0.3.3-aarch64-apple-darwin.tar.gz"
      sha256 "23da968eb2af83df46352acecaeec3f0ea941ff3c79151b2d07cc7ec083941a8"
    end
    on_intel do
      url "https://github.com/jovanfrandika/irie/releases/download/v0.3.3/irie-v0.3.3-x86_64-apple-darwin.tar.gz"
      sha256 "3b9e4baa7576f80865b70d4cbd28abc89ca4a8b3b2cd1ebff62e3763a97e4653"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jovanfrandika/irie/releases/download/v0.3.3/irie-v0.3.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "76ab16e22168a34b43d280940a3adcb8e852a07436e231f9d56ce7cdca8c394d"
    end
    on_intel do
      url "https://github.com/jovanfrandika/irie/releases/download/v0.3.3/irie-v0.3.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4911d06a20b747c1df785448e1cd36c7b9dc36a3d2d1a7f41e7cfa4ec68d8bb1"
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
