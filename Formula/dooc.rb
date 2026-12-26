class Dooc < Formula
  desc "Compile, preview, and edit documentation"
  homepage "https://github.com/dooc-dev/dooc"
  version "0.0.68"
  version_scheme 1

  on_macos do
    on_arm do
      url "https://github.com/dooc-dev/dooc/releases/download/dooc-v0.0.68/dooc-darwin-arm64.tar.gz"
      sha256 "f0600af29192bad42c8fa967dcbc2d2538c57df1a09b073bde933ffcaab2f6e5"
    end
    on_intel do
      url "https://github.com/dooc-dev/dooc/releases/download/dooc-v0.0.68/dooc-darwin-x64.tar.gz"
      sha256 "5ab5bb9d26667af8a013b3893e012ade94d04e5d3ff76de699e448aea0b012d5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dooc-dev/dooc/releases/download/dooc-v0.0.68/dooc-linux-arm64.tar.gz"
      sha256 "7baed1ee108a6afd380a5a8ce7ea5d01b9bd84bb0a6c4d5430d648d8ff8a49da"
    end
    on_intel do
      url "https://github.com/dooc-dev/dooc/releases/download/dooc-v0.0.68/dooc-linux-x64.tar.gz"
      sha256 "3fc6961dcc43cea14a8b41dd1197b4a59b03c1ad6f81abd5947cf380e0067170"
    end
  end

  def install
    bin.install "dooc"
  end

  test do
    assert_match "usage: dooc", shell_output("#{bin}/dooc --help")
  end
end
