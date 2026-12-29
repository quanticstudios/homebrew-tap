# Rendered by scripts/pkgrender in quanticstudios/pitwall for each release.
class Pitwall < Formula
  desc "Terminal multiplexer for coding agents"
  homepage "https://github.com/quanticstudios/pitwall"
  version "0.6.11"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.6.11/pitwall_darwin_arm64.tar.gz"
      sha256 "34648906fde20f5780da5addd8223da8f2c9228e075ac0de91d14781ab04e62a"
    end
    on_intel do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.6.11/pitwall_darwin_amd64.tar.gz"
      sha256 "b8d03f9416942efff76622c8eff80b1e48f2116d85e55d99fc3e0848da068537"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.6.11/pitwall_linux_arm64.tar.gz"
      sha256 "9693c759a6f7c2655ae8792897790e07f235a9ae7501275e34ed810c5611d341"
    end
    on_intel do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.6.11/pitwall_linux_amd64.tar.gz"
      sha256 "a160f466213fe27864c9308dd4b6ac92ec728ff643844d83ace1ae567474ceba"
    end
  end

  def install
    bin.install "pitwall"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pitwall --version")
  end
end
