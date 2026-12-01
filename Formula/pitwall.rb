# Rendered by scripts/pkgrender in quanticstudios/pitwall for each release.
class Pitwall < Formula
  desc "Terminal multiplexer for coding agents"
  homepage "https://github.com/quanticstudios/pitwall"
  version "0.3.24"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.3.24/pitwall_darwin_arm64.tar.gz"
      sha256 "d835b467785b1d4e09d71968bc6cbc5b70d88a5e04943e3833cdf005f5cd091e"
    end
    on_intel do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.3.24/pitwall_darwin_amd64.tar.gz"
      sha256 "c2065160a7d5f76eb96779f075e7bf84390b87fec86bcb78f0d89c0c504954a5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.3.24/pitwall_linux_arm64.tar.gz"
      sha256 "91316be1452c19c47a987cc2b7c0870ce23f6ce4e445e4a31ded17d83df2d8fc"
    end
    on_intel do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.3.24/pitwall_linux_amd64.tar.gz"
      sha256 "cc26a7cdc2d200870e50ad066e2daac85949e45015ca3cea39f9cb3c1533425d"
    end
  end

  def install
    bin.install "pitwall"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pitwall --version")
  end
end
