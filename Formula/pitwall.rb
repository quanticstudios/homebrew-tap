# Rendered by scripts/pkgrender in quanticstudios/pitwall for each release.
class Pitwall < Formula
  desc "Terminal multiplexer for coding agents"
  homepage "https://github.com/quanticstudios/pitwall"
  version "0.6.6"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.6.6/pitwall_darwin_arm64.tar.gz"
      sha256 "c59f997fdbee80fe64a5c7dddc47875f9c2d5d61f05b470b150a8a4e82094e7f"
    end
    on_intel do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.6.6/pitwall_darwin_amd64.tar.gz"
      sha256 "ee1f8832c91e7aa7fd60b34bf3a6bd45de62c31f6d9d9fd2b4a8d3a7a544be54"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.6.6/pitwall_linux_arm64.tar.gz"
      sha256 "8d169454b0a3facf53e1c5ad6bf63a805998d2f99cf282cabdac8157c59fe94f"
    end
    on_intel do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.6.6/pitwall_linux_amd64.tar.gz"
      sha256 "b2fbbf265592bafd6f1bb5df6c20b2a6dad08dac8a437b4b8fd48980d4ffb71a"
    end
  end

  def install
    bin.install "pitwall"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pitwall --version")
  end
end
