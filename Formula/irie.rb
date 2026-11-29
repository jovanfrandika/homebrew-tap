class Irie < Formula
  desc "Spotify client for the terminal: play, visualize, browse, queue and Jam"
  homepage "https://github.com/jovanfrandika/irie"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/jovanfrandika/irie/releases/download/v0.3.0/irie-v0.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "909782a243c643fa850dbe5a8ca4b1b078c076680d3d93e3570718daa4c4f396"
    end
    on_intel do
      url "https://github.com/jovanfrandika/irie/releases/download/v0.3.0/irie-v0.3.0-x86_64-apple-darwin.tar.gz"
      sha256 "4f937f797ba9fbd5a0c63628a9c257ad7082c9fe7ee7737ed51ebb917f4dd67b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jovanfrandika/irie/releases/download/v0.3.0/irie-v0.3.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "953aef589aa38a77eefebad08613149def9e1e676e93e06970e1ffb592c08d25"
    end
    on_intel do
      url "https://github.com/jovanfrandika/irie/releases/download/v0.3.0/irie-v0.3.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2d5bd520c62b2e5c10902729632fc57c936d3e02e347ccebe881260ec9128ac3"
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
