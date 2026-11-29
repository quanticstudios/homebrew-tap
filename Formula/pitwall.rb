# Rendered by scripts/pkgrender in quanticstudios/pitwall for each release.
class Pitwall < Formula
  desc "Terminal multiplexer for coding agents"
  homepage "https://github.com/quanticstudios/pitwall"
  version "0.3.19"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.3.19/pitwall_darwin_arm64.tar.gz"
      sha256 "c6980bb0349a9ea2aeff0d072eba095397c38560d73dd5e3b78376fbf9f0527d"
    end
    on_intel do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.3.19/pitwall_darwin_amd64.tar.gz"
      sha256 "e3bb3294a96fdf60e6dcb154a4a6ac92abf4217ec2bad41fab612aa358945f8b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.3.19/pitwall_linux_arm64.tar.gz"
      sha256 "2d6852bf6c5ad01805fec28883161f2a177f9d75ce9a6dd5ce7ad5572c53ab79"
    end
    on_intel do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.3.19/pitwall_linux_amd64.tar.gz"
      sha256 "3053683f1ff5a1f515d3259831b8750e10e5264a7e37c7b41f8c61235f4f7909"
    end
  end

  def install
    bin.install "pitwall"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pitwall --version")
  end
end
