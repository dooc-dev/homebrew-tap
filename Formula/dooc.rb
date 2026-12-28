class Dooc < Formula
  desc "Compile, preview, and edit documentation"
  homepage "https://github.com/dooc-dev/dooc"
  version "0.0.71"
  version_scheme 1

  on_macos do
    on_arm do
      url "https://github.com/dooc-dev/dooc/releases/download/dooc-v0.0.71/dooc-darwin-arm64.tar.gz"
      sha256 "c0ab509af388f66542e3497fa99fe2c79d66deeb712f35d815eee40a61684143"
    end
    on_intel do
      url "https://github.com/dooc-dev/dooc/releases/download/dooc-v0.0.71/dooc-darwin-x64.tar.gz"
      sha256 "412cde4168f83ac2579abe74d4fd8de6e980cd07502c3b362d1effb2e8085966"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dooc-dev/dooc/releases/download/dooc-v0.0.71/dooc-linux-arm64.tar.gz"
      sha256 "ec614c2eb14ccc48d44f233a7e56e345c89732715dcb8512658a7e7c3ff12af1"
    end
    on_intel do
      url "https://github.com/dooc-dev/dooc/releases/download/dooc-v0.0.71/dooc-linux-x64.tar.gz"
      sha256 "d42c4f9d01608cadfb4edfff7fb72c5ea15abd248576fff8adbe3d41687055f1"
    end
  end

  def install
    bin.install "dooc"
  end

  test do
    assert_match "usage: dooc", shell_output("#{bin}/dooc --help")
  end
end
