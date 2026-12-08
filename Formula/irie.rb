class Irie < Formula
  desc "Spotify client for the terminal: play, visualize, browse, queue and Jam"
  homepage "https://github.com/jovanfrandika/irie"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/jovanfrandika/irie/releases/download/v0.3.4/irie-v0.3.4-aarch64-apple-darwin.tar.gz"
      sha256 "829ae8c65848b1455e67ad562cde7e966e6cdeecb4a3c9e33a9dd8c444b5a14e"
    end
    on_intel do
      url "https://github.com/jovanfrandika/irie/releases/download/v0.3.4/irie-v0.3.4-x86_64-apple-darwin.tar.gz"
      sha256 "34a1b9df3c570f457be31aed39854ee9216ccc31f43574f98aae9275fcd07e96"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jovanfrandika/irie/releases/download/v0.3.4/irie-v0.3.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "89f7cdaeccb8a8fd7ab070539a14548a6a1e24cb42687a61117f2474ead58ac1"
    end
    on_intel do
      url "https://github.com/jovanfrandika/irie/releases/download/v0.3.4/irie-v0.3.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8fc15b5418ece047c784810011bec719f1dc7b53c580e4f3cfa7ee6583594bf4"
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
