# Rendered by scripts/pkgrender in quanticstudios/pitwall for each release.
class Pitwall < Formula
  desc "Terminal multiplexer for coding agents"
  homepage "https://github.com/quanticstudios/pitwall"
  version "0.6.10"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.6.10/pitwall_darwin_arm64.tar.gz"
      sha256 "27747182a4fa96e34a7c2e502cceb9e7603c3fa272d032c17a3dfdfd9ce3bf7a"
    end
    on_intel do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.6.10/pitwall_darwin_amd64.tar.gz"
      sha256 "b1ed6f893b2876e71edc652d7492a7835dc25b5d8a16626c47e27b9ef5754f8a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.6.10/pitwall_linux_arm64.tar.gz"
      sha256 "82b2c30e3b57576507a8dc3ab34778db737ea2352705469e0c170753d5c945c6"
    end
    on_intel do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.6.10/pitwall_linux_amd64.tar.gz"
      sha256 "88605f25ebf440f0d3cb03f837bc3a0f1429bda3134d9b5baafbf14392224aee"
    end
  end

  def install
    bin.install "pitwall"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pitwall --version")
  end
end
