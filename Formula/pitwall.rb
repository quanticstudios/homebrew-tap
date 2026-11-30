# Rendered by scripts/pkgrender in quanticstudios/pitwall for each release.
class Pitwall < Formula
  desc "Terminal multiplexer for coding agents"
  homepage "https://github.com/quanticstudios/pitwall"
  version "0.3.20"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.3.20/pitwall_darwin_arm64.tar.gz"
      sha256 "7de04482b53f9c16c34e9b763c7b7a3234a89a87948a4374513f6f487181e7b4"
    end
    on_intel do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.3.20/pitwall_darwin_amd64.tar.gz"
      sha256 "e9c226eae2954341c80f46c2430990be863075f36d431f27663973032bdf79ad"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.3.20/pitwall_linux_arm64.tar.gz"
      sha256 "c9c33faa1f32e3f41c63a4f6de550e90f07896913105d79bd10e2747f5ef72d6"
    end
    on_intel do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.3.20/pitwall_linux_amd64.tar.gz"
      sha256 "4e6fd457f21cb20e5eb6cfd019135ab3ed26b2c4f2392ea4b8dda894f06478cb"
    end
  end

  def install
    bin.install "pitwall"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pitwall --version")
  end
end
