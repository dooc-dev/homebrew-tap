class Dooc < Formula
  desc "Compile, preview, and edit documentation"
  homepage "https://github.com/dooc-dev/dooc"
  version "0.0.70"
  version_scheme 1

  on_macos do
    on_arm do
      url "https://github.com/dooc-dev/dooc/releases/download/dooc-v0.0.70/dooc-darwin-arm64.tar.gz"
      sha256 "e3f1bfecb1f69be75e3e2aeaa12571b569476e337fd9e950ce230aba69185c47"
    end
    on_intel do
      url "https://github.com/dooc-dev/dooc/releases/download/dooc-v0.0.70/dooc-darwin-x64.tar.gz"
      sha256 "d0ea66d5d0a55c7199b223f1b3391c5d6f41d64843ecf4ae948e894431ebfdc3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dooc-dev/dooc/releases/download/dooc-v0.0.70/dooc-linux-arm64.tar.gz"
      sha256 "146d5116d0aed1c722c4d65ef4c4d33c3db2eb91cde2d5da863017395b681277"
    end
    on_intel do
      url "https://github.com/dooc-dev/dooc/releases/download/dooc-v0.0.70/dooc-linux-x64.tar.gz"
      sha256 "88bb501b6957c7366155f4a61954d80a058c0482c5f17d27cb13be63ab0f6bf1"
    end
  end

  def install
    bin.install "dooc"
  end

  test do
    assert_match "usage: dooc", shell_output("#{bin}/dooc --help")
  end
end
