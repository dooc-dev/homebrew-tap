class Dooc < Formula
  desc "Compile, preview, and edit documentation"
  homepage "https://github.com/dooc-dev/dooc"
  version "0.0.69"
  version_scheme 1

  on_macos do
    on_arm do
      url "https://github.com/dooc-dev/dooc/releases/download/dooc-v0.0.69/dooc-darwin-arm64.tar.gz"
      sha256 "ae7d404434ba30ba02682a8f4c14ce131538921d1330816007729eb1cf558985"
    end
    on_intel do
      url "https://github.com/dooc-dev/dooc/releases/download/dooc-v0.0.69/dooc-darwin-x64.tar.gz"
      sha256 "38ddc3d3d6dbaa40ea132000700ddf5328cff8fc70cfe68c3e26c7067ccc23ed"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dooc-dev/dooc/releases/download/dooc-v0.0.69/dooc-linux-arm64.tar.gz"
      sha256 "0d67f0ee96a623cb7bedce714da5d4731fab58cf09895e342fd38d11c66720af"
    end
    on_intel do
      url "https://github.com/dooc-dev/dooc/releases/download/dooc-v0.0.69/dooc-linux-x64.tar.gz"
      sha256 "705131a28302a45e23692ff1251ce997db5b6f3d74030d7ff4164a61283a8300"
    end
  end

  def install
    bin.install "dooc"
  end

  test do
    assert_match "usage: dooc", shell_output("#{bin}/dooc --help")
  end
end
