class Irie < Formula
  desc "Spotify client for the terminal: play, visualize, browse, queue and lyrics"
  homepage "https://github.com/jovanfrandika/irie"
  license "MIT"

  depends_on :macos

  on_macos do
    on_arm do
      url "https://github.com/jovanfrandika/irie/releases/download/v0.12.1/irie-v0.12.1-aarch64-apple-darwin.tar.gz"
      sha256 "5ff33276f61912eefa01f58ac79ae8359676f0d51ce19073183d5c1e93cc900c"
    end
    on_intel do
      url "https://github.com/jovanfrandika/irie/releases/download/v0.12.1/irie-v0.12.1-x86_64-apple-darwin.tar.gz"
      sha256 "82f7aa359d3508892adf98ae20bb75ce449b4d038cf89df076813dcf39a373d3"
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
