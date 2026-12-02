# Rendered by scripts/pkgrender in quanticstudios/pitwall for each release.
class Pitwall < Formula
  desc "Terminal multiplexer for coding agents"
  homepage "https://github.com/quanticstudios/pitwall"
  version "0.3.26"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.3.26/pitwall_darwin_arm64.tar.gz"
      sha256 "307964f4f5c6b6e20fceae6434957238b70db2e181ecf757793526aecd995d59"
    end
    on_intel do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.3.26/pitwall_darwin_amd64.tar.gz"
      sha256 "7b3dfc0e51f6f0526e16640db0e95b88fd54127d1780a92b532f4776d6a133c7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.3.26/pitwall_linux_arm64.tar.gz"
      sha256 "0eaeb7b311144747d3efb68c2a433257d2e70b86a0fce5ca74f6bb499a71b778"
    end
    on_intel do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.3.26/pitwall_linux_amd64.tar.gz"
      sha256 "138baef8a20a59e743f41d52d32be9621a001ec043354ec705f973a6f09cbfcf"
    end
  end

  def install
    bin.install "pitwall"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pitwall --version")
  end
end
