class Dooc < Formula
  desc "Compile, preview, and edit documentation"
  homepage "https://github.com/dooc-dev/dooc"
  version "0.0.74"
  version_scheme 1

  on_macos do
    on_arm do
      url "https://github.com/dooc-dev/dooc/releases/download/dooc-v0.0.74/dooc-darwin-arm64.tar.gz"
      sha256 "e0aa8e8084e8cdfcdf62bd00015002ece43e4349ae24604240b15e0ddc5cfa2c"
    end
    on_intel do
      url "https://github.com/dooc-dev/dooc/releases/download/dooc-v0.0.74/dooc-darwin-x64.tar.gz"
      sha256 "f4ac204c6977979e58cb688e6b94198e5b736fe11c3a736c45948fc205c8aaba"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dooc-dev/dooc/releases/download/dooc-v0.0.74/dooc-linux-arm64.tar.gz"
      sha256 "cd49615066ab7d88e35b9199d55f34cc93df77e34d2180f6462f5280f8c07535"
    end
    on_intel do
      url "https://github.com/dooc-dev/dooc/releases/download/dooc-v0.0.74/dooc-linux-x64.tar.gz"
      sha256 "33f6362a7f61ffc7d68f5ffb9d9630756493fe9ac1d4832901d6d405e7d78d75"
    end
  end

  def install
    bin.install "dooc"
  end

  test do
    assert_match "usage: dooc", shell_output("#{bin}/dooc --help")
  end
end
