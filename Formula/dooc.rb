class Dooc < Formula
  desc "Compile, preview, and edit documentation"
  homepage "https://github.com/dooc-dev/dooc"
  version "0.0.73"
  version_scheme 1

  on_macos do
    on_arm do
      url "https://github.com/dooc-dev/dooc/releases/download/dooc-v0.0.73/dooc-darwin-arm64.tar.gz"
      sha256 "5012b79539d61bfddd1c1e20253fb110c35cb0bb4f344eaadffffefdd6c08c5a"
    end
    on_intel do
      url "https://github.com/dooc-dev/dooc/releases/download/dooc-v0.0.73/dooc-darwin-x64.tar.gz"
      sha256 "158bdab85af777d8d256889a2f048db41d6d868f538a88949e05fc45196a08d6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dooc-dev/dooc/releases/download/dooc-v0.0.73/dooc-linux-arm64.tar.gz"
      sha256 "77f72c7f700aa6139e63a34e8770cc7d32c7eea25a5c054123590bb7ca558ab6"
    end
    on_intel do
      url "https://github.com/dooc-dev/dooc/releases/download/dooc-v0.0.73/dooc-linux-x64.tar.gz"
      sha256 "81c468bca7dd77817d7672569f4052b58caa6ab36c27bd719f6ebe1eaf8c9b9e"
    end
  end

  def install
    bin.install "dooc"
  end

  test do
    assert_match "usage: dooc", shell_output("#{bin}/dooc --help")
  end
end
