class Dooc < Formula
  desc "Compile, preview, and edit documentation"
  homepage "https://github.com/dooc-dev/dooc"
  version "0.0.67"
  version_scheme 1

  on_macos do
    on_arm do
      url "https://github.com/dooc-dev/dooc/releases/download/dooc-v0.0.67/dooc-darwin-arm64.tar.gz"
      sha256 "e7ef794ff89a88022966542f961c42846622ca128dda02c6292bf8cfd6c9ec48"
    end
    on_intel do
      url "https://github.com/dooc-dev/dooc/releases/download/dooc-v0.0.67/dooc-darwin-x64.tar.gz"
      sha256 "3e64033e2e9ec3835097f6d5ccab4e8f17eee006e229dd5f86a7c20ecb7d68b2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dooc-dev/dooc/releases/download/dooc-v0.0.67/dooc-linux-arm64.tar.gz"
      sha256 "f8311f5a5d9e3154c76cf2b7e11f1243fca1bcd3b350016954d9c03fdd0e2fcf"
    end
    on_intel do
      url "https://github.com/dooc-dev/dooc/releases/download/dooc-v0.0.67/dooc-linux-x64.tar.gz"
      sha256 "613cd4ef4ea4ccc4d0e0962741ba160fe8739beeea8844c264b9206443ded8a3"
    end
  end

  def install
    bin.install "dooc"
  end

  test do
    assert_match "usage: dooc", shell_output("#{bin}/dooc --help")
  end
end
