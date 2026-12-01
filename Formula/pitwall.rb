# Rendered by scripts/pkgrender in quanticstudios/pitwall for each release.
class Pitwall < Formula
  desc "Terminal multiplexer for coding agents"
  homepage "https://github.com/quanticstudios/pitwall"
  version "0.3.22"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.3.22/pitwall_darwin_arm64.tar.gz"
      sha256 "3f5360c5b2dec66683ef47728825e40df41dad22dea623751378dd0fc0e03993"
    end
    on_intel do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.3.22/pitwall_darwin_amd64.tar.gz"
      sha256 "6ee98ce75d4e340bbb8f947ac6dda09d5008877baff923e67a8068077a19cb2c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.3.22/pitwall_linux_arm64.tar.gz"
      sha256 "c0539d886dcc779774c0e449a971938845da242250bf35f1d0421b3d8da8058f"
    end
    on_intel do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.3.22/pitwall_linux_amd64.tar.gz"
      sha256 "75026171f0b3343721abdd5c0edfc591fc41698c184594c7784e56a3ce2916a1"
    end
  end

  def install
    bin.install "pitwall"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pitwall --version")
  end
end
