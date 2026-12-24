class Dooc < Formula
  desc "Compile, preview, and edit documentation"
  homepage "https://github.com/dooc-dev/dooc"
  version "0.0.65"
  version_scheme 1

  on_macos do
    on_arm do
      url "https://github.com/dooc-dev/dooc/releases/download/dooc-v0.0.65/dooc-darwin-arm64.tar.gz"
      sha256 "96807e54e5f114b85bf6dc678da0e9d10809e8a595ae7a3e0786811b34957595"
    end
    on_intel do
      url "https://github.com/dooc-dev/dooc/releases/download/dooc-v0.0.65/dooc-darwin-x64.tar.gz"
      sha256 "07b0f6ab442168d6738c09655e33402edbeea334deb5e5015730e25bec49cb2f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/dooc-dev/dooc/releases/download/dooc-v0.0.65/dooc-linux-arm64.tar.gz"
      sha256 "4a0f4e3317be1c5f679ca3a654cbc3eac573f85c1d7dc242689343c3cfc9fe41"
    end
    on_intel do
      url "https://github.com/dooc-dev/dooc/releases/download/dooc-v0.0.65/dooc-linux-x64.tar.gz"
      sha256 "456aeb9b33548c98e4a00b8ec014ff7a0e864093b55311692b3b184c2b96fbb4"
    end
  end

  def install
    bin.install "dooc"
  end

  test do
    assert_match "usage: dooc", shell_output("#{bin}/dooc --help")
  end
end
