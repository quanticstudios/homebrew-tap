# Rendered by scripts/pkgrender in quanticstudios/pitwall for each release.
class Pitwall < Formula
  desc "Terminal multiplexer for coding agents"
  homepage "https://github.com/quanticstudios/pitwall"
  version "0.6.13"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.6.13/pitwall_darwin_arm64.tar.gz"
      sha256 "fc265d4ef4bfffce3e440e70a216400d313ad38d163c15d170d8552cde2a283a"
    end
    on_intel do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.6.13/pitwall_darwin_amd64.tar.gz"
      sha256 "3bdc023a7fb746afc2faad834fecb644617d50dab70369671fba679adde2eb6f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.6.13/pitwall_linux_arm64.tar.gz"
      sha256 "1e5b6c0d245b56277ee5ab63b9f51d71edbada9bf6c2453afdeade523484f282"
    end
    on_intel do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.6.13/pitwall_linux_amd64.tar.gz"
      sha256 "6a6a88ca3d39c19dd68063a97f0b8d6e3fb18b96ea06ddc96dfd5fd7be941d8b"
    end
  end

  def install
    bin.install "pitwall"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pitwall --version")
  end
end
