# Rendered by scripts/pkgrender in quanticstudios/pitwall for each release.
class Pitwall < Formula
  desc "Terminal multiplexer for coding agents"
  homepage "https://github.com/quanticstudios/pitwall"
  version "0.6.7"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.6.7/pitwall_darwin_arm64.tar.gz"
      sha256 "aea680cd0a057a6718c329f6fe0ce37da2eec3fbc8787f594c33dcb2c6123027"
    end
    on_intel do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.6.7/pitwall_darwin_amd64.tar.gz"
      sha256 "bd8b0bc1b6cb02e0739a29786b67498577ca4db0c1004f1cdbef6d96a8d5478c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.6.7/pitwall_linux_arm64.tar.gz"
      sha256 "d1f621afebd399ad7244ead3ea7d518c5fe8e3483926344c900e5ae57bad82a6"
    end
    on_intel do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.6.7/pitwall_linux_amd64.tar.gz"
      sha256 "7ebb828f84e4455ca13d6f345d3f07deef26ddacdfadc8f1e5776d8083db989c"
    end
  end

  def install
    bin.install "pitwall"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pitwall --version")
  end
end
