# Rendered by scripts/pkgrender in quanticstudios/pitwall for each release.
class Pitwall < Formula
  desc "Terminal multiplexer for coding agents"
  homepage "https://github.com/quanticstudios/pitwall"
  version "0.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.4.0/pitwall_darwin_arm64.tar.gz"
      sha256 "c249635f6679e797e696a6c498d4626176e5fb3e1f9096b4c176afdb1d9932fb"
    end
    on_intel do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.4.0/pitwall_darwin_amd64.tar.gz"
      sha256 "831cf7fd7cf22d137194d5d98b30885a9fc96608be32184c8f7a2474e2945f36"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.4.0/pitwall_linux_arm64.tar.gz"
      sha256 "0a3571ba90f77ccc98954d61fd7a926c72a5eec27a91b17e1180872e8d5b8d96"
    end
    on_intel do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.4.0/pitwall_linux_amd64.tar.gz"
      sha256 "c7e2dca0cd311513dba0f8f37b0f50bdb0bdcae230939332ba83ed4c0c8f9702"
    end
  end

  def install
    bin.install "pitwall"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pitwall --version")
  end
end
