# Rendered by scripts/pkgrender in quanticstudios/pitwall for each release.
class Pitwall < Formula
  desc "Terminal multiplexer for coding agents"
  homepage "https://github.com/quanticstudios/pitwall"
  version "0.6.15"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.6.15/pitwall_darwin_arm64.tar.gz"
      sha256 "15a1dea68556b8ce878535777de6721b385d315f423cd07fcbdc76296bfc27c8"
    end
    on_intel do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.6.15/pitwall_darwin_amd64.tar.gz"
      sha256 "c1d47bcacac5907af60479473ef9aad2ac173452860d19e3fa7552438542d94f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.6.15/pitwall_linux_arm64.tar.gz"
      sha256 "5ae61cd9525d81df1e8a463dab2baee83a8c9473c9b606fd7b4ca2d3313add48"
    end
    on_intel do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.6.15/pitwall_linux_amd64.tar.gz"
      sha256 "092c102dccc2e11ef048e81ed49ddaa3b5299eb99c54872c642f1c896a500017"
    end
  end

  def install
    bin.install "pitwall"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pitwall --version")
  end
end
