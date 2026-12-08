class Irie < Formula
  desc "Spotify client for the terminal: play, visualize, browse, queue and Jam"
  homepage "https://github.com/jovanfrandika/irie"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/jovanfrandika/irie/releases/download/v0.3.2/irie-v0.3.2-aarch64-apple-darwin.tar.gz"
      sha256 "f6d0ef309cc973f4e77072f60c8458e9a2e191da1185fcbdf69d1388cea518e3"
    end
    on_intel do
      url "https://github.com/jovanfrandika/irie/releases/download/v0.3.2/irie-v0.3.2-x86_64-apple-darwin.tar.gz"
      sha256 "8079429b3dc6b1dab25aef31df67445be5494233fb67301eb1b29d5226254014"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jovanfrandika/irie/releases/download/v0.3.2/irie-v0.3.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "fb23364b4495469135cdac79e37666dcf32ede5286819f62969c8af23f1706dd"
    end
    on_intel do
      url "https://github.com/jovanfrandika/irie/releases/download/v0.3.2/irie-v0.3.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a59e2daad3c48d83d81945a16acb25275cdbfd10e9d2e31db6235f0ad45aab94"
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
