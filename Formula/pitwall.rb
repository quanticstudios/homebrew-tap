# Rendered by scripts/pkgrender in quanticstudios/pitwall for each release.
class Pitwall < Formula
  desc "Terminal multiplexer for coding agents"
  homepage "https://github.com/quanticstudios/pitwall"
  version "0.5.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.5.1/pitwall_darwin_arm64.tar.gz"
      sha256 "e27ec982d18667433259549d3b2e3e1480f12276102d99153e06c8e75ee02b5b"
    end
    on_intel do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.5.1/pitwall_darwin_amd64.tar.gz"
      sha256 "7365cf9a675b231ca04ae0f19f71ea20ea62e24491e13e1a0413a9ce2bf2e43c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.5.1/pitwall_linux_arm64.tar.gz"
      sha256 "1c66a1d686c6eacd8aa7362536a7a68cef6bec10c76d138b579f89d12ce879d8"
    end
    on_intel do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.5.1/pitwall_linux_amd64.tar.gz"
      sha256 "2bfea054bf23b4387c24438b9b3fdc985af33242570bf4c48fbc6f8992401fe1"
    end
  end

  def install
    bin.install "pitwall"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pitwall --version")
  end
end
