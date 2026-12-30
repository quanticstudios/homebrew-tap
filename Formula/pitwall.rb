# Rendered by scripts/pkgrender in quanticstudios/pitwall for each release.
class Pitwall < Formula
  desc "Terminal multiplexer for coding agents"
  homepage "https://github.com/quanticstudios/pitwall"
  version "0.6.14"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.6.14/pitwall_darwin_arm64.tar.gz"
      sha256 "3bc446b189f326e3f7c2a01a924f26528956e308a6aa438c7d725dfa6f6d197b"
    end
    on_intel do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.6.14/pitwall_darwin_amd64.tar.gz"
      sha256 "5a2d8fc94cc42cf73e58839860f44cd2de27ce42db774a1f6b19fbc7f540c6ea"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.6.14/pitwall_linux_arm64.tar.gz"
      sha256 "71cfadc37e760ebdf097ad13ab780982127c191fbd9ea019abe82eb5ba5a987f"
    end
    on_intel do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.6.14/pitwall_linux_amd64.tar.gz"
      sha256 "8db418f380ec993b58d0f8541ba2269ba4ebe4a2116c0fa1cfff578408ca5130"
    end
  end

  def install
    bin.install "pitwall"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pitwall --version")
  end
end
