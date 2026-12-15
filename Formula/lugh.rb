class Lugh < Formula
  desc "LinkedIn from the terminal: multiple accounts, jobs, resume, profile, messages"
  homepage "https://github.com/jovanfrandika/lugh"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/jovanfrandika/lugh/releases/download/v0.6.2/lugh-v0.6.2-aarch64-apple-darwin.tar.gz"
      sha256 "2902eeffd6cc20205ead7745563214d14d5d66a1d2f8d3bd73d7fb2cd5d4b7de"
    end
    on_intel do
      url "https://github.com/jovanfrandika/lugh/releases/download/v0.6.2/lugh-v0.6.2-x86_64-apple-darwin.tar.gz"
      sha256 "cc8ba513ea33ad9592e209bd7e63791042762f13c7bddcbae4c1d724df75854d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/jovanfrandika/lugh/releases/download/v0.6.2/lugh-v0.6.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "df7866163121be566ba67f5817942fc33db35676b0279412a1fffcd5cee2a731"
    end
    on_intel do
      url "https://github.com/jovanfrandika/lugh/releases/download/v0.6.2/lugh-v0.6.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "71e34965b3a36664a03d308d1ef30a490f06d78efc836a1895550e8ddd1095b4"
    end
  end

  def install
    bin.install "lugh"
  end

  def caveats
    <<~EOS
      Job search works right away. For everything else, sign in a profile:
        lugh profile add <name>
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/lugh --version")
  end
end
