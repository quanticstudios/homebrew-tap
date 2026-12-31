# Rendered by scripts/pkgrender in quanticstudios/pitwall for each release.
class Pitwall < Formula
  desc "Terminal multiplexer for coding agents"
  homepage "https://github.com/quanticstudios/pitwall"
  version "0.6.17"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.6.17/pitwall_darwin_arm64.tar.gz"
      sha256 "0d89c322037383889ca42ea418a8b20ed362c2993d5f0f5a8f06ea9f74273c0e"
    end
    on_intel do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.6.17/pitwall_darwin_amd64.tar.gz"
      sha256 "6e72035d398c01aa07a82a3303533dff24aba6a196ea7fc3277eb3ab1fe3f5f9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.6.17/pitwall_linux_arm64.tar.gz"
      sha256 "069880ea7c873400ab5f898f28a2933babe52dad5a88f4e2363d667642ff3c48"
    end
    on_intel do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.6.17/pitwall_linux_amd64.tar.gz"
      sha256 "9f17df43e28a3302cd9977d03a9efbbd18db6d14ccccd4cfafd615d2e63ebadb"
    end
  end

  def install
    bin.install "pitwall"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pitwall --version")
  end
end
