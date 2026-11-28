# Rendered by scripts/pkgrender in quanticstudios/pitwall for each release.
class Pitwall < Formula
  desc "Terminal multiplexer for coding agents"
  homepage "https://github.com/quanticstudios/pitwall"
  version "0.3.17"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.3.17/pitwall_darwin_arm64.tar.gz"
      sha256 "c56755931cf0a3cc90a9381967813ce89560d5d229b008e46ff1a84e835edf4f"
    end
    on_intel do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.3.17/pitwall_darwin_amd64.tar.gz"
      sha256 "067c92976f24040026e037d0fda3451a0b2b275467c8ef5ae7eb02eb217ef191"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.3.17/pitwall_linux_arm64.tar.gz"
      sha256 "3e1b406bbe9ddb359b5c303728b9192f3e0c68820e02e9e8db3d1a9882b0e145"
    end
    on_intel do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.3.17/pitwall_linux_amd64.tar.gz"
      sha256 "3046a4f3413dae202858ae711a673e974c72beac1d71881b6ac83ff14b1225ea"
    end
  end

  def install
    bin.install "pitwall"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pitwall --version")
  end
end
