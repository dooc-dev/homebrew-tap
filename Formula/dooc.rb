class Dooc < Formula
  desc "Compile, preview, and edit documentation"
  homepage "https://github.com/dooc-dev/dooc"
  version "0.0.66"
  version_scheme 1

  on_macos do
    on_arm do
      url "https://github.com/dooc-dev/dooc/releases/download/dooc-v0.0.66/dooc-darwin-arm64.tar.gz"
      sha256 "d40ae701229b4a349e0c20cab4f21e454b1893987074770ae876df79e42d65cc"
    end
    on_intel do
      url "https://github.com/dooc-dev/dooc/releases/download/dooc-v0.0.66/dooc-darwin-x64.tar.gz"
      sha256 "3ae800057e472848002a069f6762ff094005cec8469256e1934ab7c9336003a3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dooc-dev/dooc/releases/download/dooc-v0.0.66/dooc-linux-arm64.tar.gz"
      sha256 "86e7b2971662e6b7330556fbb1cfa482d0599d62e329551d7fc27f1ecb31b99b"
    end
    on_intel do
      url "https://github.com/dooc-dev/dooc/releases/download/dooc-v0.0.66/dooc-linux-x64.tar.gz"
      sha256 "355d9c7e45406a36bb38e32b408e5b37582506f4a85cd332abef00d38d512741"
    end
  end

  def install
    bin.install "dooc"
  end

  test do
    assert_match "usage: dooc", shell_output("#{bin}/dooc --help")
  end
end
