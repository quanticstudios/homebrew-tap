# Rendered by scripts/pkgrender in quanticstudios/pitwall for each release.
class Pitwall < Formula
  desc "Terminal multiplexer for coding agents"
  homepage "https://github.com/quanticstudios/pitwall"
  version "0.6.8"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.6.8/pitwall_darwin_arm64.tar.gz"
      sha256 "4c0a3107d65a204d5c782dcfcd6227e23f33d85dcee2428b74a5014654503890"
    end
    on_intel do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.6.8/pitwall_darwin_amd64.tar.gz"
      sha256 "89a3957b3483fbec40f1bd5eb81444c076ea3c2c3c42a95391381e5716855c37"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.6.8/pitwall_linux_arm64.tar.gz"
      sha256 "edd7e0b40efeb0352f7ab8b1cf5e1d0eff741475a7fc5ca56a9c84cb34066a1a"
    end
    on_intel do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.6.8/pitwall_linux_amd64.tar.gz"
      sha256 "683afafc3e836b39a131a8553ac56940ac699daf8c6499da6bbb488f1540a87c"
    end
  end

  def install
    bin.install "pitwall"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pitwall --version")
  end
end
