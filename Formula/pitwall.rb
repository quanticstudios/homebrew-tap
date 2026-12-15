# Rendered by scripts/pkgrender in quanticstudios/pitwall for each release.
class Pitwall < Formula
  desc "Terminal multiplexer for coding agents"
  homepage "https://github.com/quanticstudios/pitwall"
  version "0.6.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.6.0/pitwall_darwin_arm64.tar.gz"
      sha256 "6d4808756a068cf8a59a5c7a1b556d4f67c746f355c41dfaae3111712190cf56"
    end
    on_intel do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.6.0/pitwall_darwin_amd64.tar.gz"
      sha256 "dbfd0c0ee45b3cdd6ae6f36c355d9feb4b2694a2bb739e337eb30b6aec5a779c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.6.0/pitwall_linux_arm64.tar.gz"
      sha256 "b39ee51db61bb8d42bcd29cec09cdf30c59664bc150e1a0dd8436c3d73ac863c"
    end
    on_intel do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.6.0/pitwall_linux_amd64.tar.gz"
      sha256 "ecd3440a4af3daa9ff25b14d5378131c4dc0bede29e9978cdd917332a0fcf97e"
    end
  end

  def install
    bin.install "pitwall"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pitwall --version")
  end
end
