# Rendered by scripts/pkgrender in quanticstudios/pitwall for each release.
class Pitwall < Formula
  desc "Terminal multiplexer for coding agents"
  homepage "https://github.com/quanticstudios/pitwall"
  version "0.3.18"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.3.18/pitwall_darwin_arm64.tar.gz"
      sha256 "3ae7abe1036cb970a467af721741928b346880d3abf6f2e6de51fb35e7beed66"
    end
    on_intel do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.3.18/pitwall_darwin_amd64.tar.gz"
      sha256 "014c0363ed21fe124088ce1528a13f20d2219f1eeee0ed8dcb7fec430cae51c9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.3.18/pitwall_linux_arm64.tar.gz"
      sha256 "0ce322ae1736b67a359be9dfa66f2d5179f57ee0986016b74b017ff7edec41de"
    end
    on_intel do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.3.18/pitwall_linux_amd64.tar.gz"
      sha256 "0f8dfe90a9c90d6c260c1185ba25bceb06073fcc5d6685f2fd09626b5ebaa4ff"
    end
  end

  def install
    bin.install "pitwall"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pitwall --version")
  end
end
