# Rendered by scripts/pkgrender in quanticstudios/pitwall for each release.
class Pitwall < Formula
  desc "Terminal multiplexer for coding agents"
  homepage "https://github.com/quanticstudios/pitwall"
  version "0.5.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.5.0/pitwall_darwin_arm64.tar.gz"
      sha256 "cfef81b0903b191443a9c599393c8b857df7b33c24570d76032868329a610a36"
    end
    on_intel do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.5.0/pitwall_darwin_amd64.tar.gz"
      sha256 "094c2b95c990509d244a747633cee1ddb1a4ad930cb0df4652465d28f7bf380c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.5.0/pitwall_linux_arm64.tar.gz"
      sha256 "d5fcd919cb575a1d66204be34d89707ccd5a3cd19bcf3014f133f7c246651dbe"
    end
    on_intel do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.5.0/pitwall_linux_amd64.tar.gz"
      sha256 "e09557c9fb7dfc68a0ec6c6051754d69c99b0e943cb71a4034ab2d16344ef3a3"
    end
  end

  def install
    bin.install "pitwall"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pitwall --version")
  end
end
