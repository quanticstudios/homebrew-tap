# Rendered by scripts/pkgrender in quanticstudios/pitwall for each release.
class Pitwall < Formula
  desc "Terminal multiplexer for coding agents"
  homepage "https://github.com/quanticstudios/pitwall"
  version "0.6.12"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.6.12/pitwall_darwin_arm64.tar.gz"
      sha256 "56a8677c0970e7a2e19b954389deda76856145ed6f25da0756f638df7b1a0b24"
    end
    on_intel do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.6.12/pitwall_darwin_amd64.tar.gz"
      sha256 "a2f47dfb6de8ca2870b37e7cbbe377f451d4b9392b880b925270f12cc47d9fdf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.6.12/pitwall_linux_arm64.tar.gz"
      sha256 "dcd5a8508822531a69f56f82977e5b223a840bbb2b51b1977a5d671267a7f816"
    end
    on_intel do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.6.12/pitwall_linux_amd64.tar.gz"
      sha256 "381784f18a9464f8625dbe244e841e320c959d732af7d9d7c2818a0025613cd0"
    end
  end

  def install
    bin.install "pitwall"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pitwall --version")
  end
end
