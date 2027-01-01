# Rendered by scripts/pkgrender in quanticstudios/pitwall for each release.
class Pitwall < Formula
  desc "Terminal multiplexer for coding agents"
  homepage "https://github.com/quanticstudios/pitwall"
  version "0.6.19"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.6.19/pitwall_darwin_arm64.tar.gz"
      sha256 "334958ac8666808a862328f9c319a8aaa254f73906a6492a7eb2b925355bb3fa"
    end
    on_intel do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.6.19/pitwall_darwin_amd64.tar.gz"
      sha256 "7d6a3be819dd23547c0a10c65dc6a1a2cc17a1d09d38dba99453a83a16d3b52f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.6.19/pitwall_linux_arm64.tar.gz"
      sha256 "06347ae23c191767ccc42bb21090f5d8a37219b5a280d1baf164bfffc82d3241"
    end
    on_intel do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.6.19/pitwall_linux_amd64.tar.gz"
      sha256 "fd00672160fe799cb588b118f4422da2801591cabd6f618dfd3bf35e30577800"
    end
  end

  def install
    bin.install "pitwall"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pitwall --version")
  end
end
