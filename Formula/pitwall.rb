# Rendered by scripts/pkgrender in quanticstudios/pitwall for each release.
class Pitwall < Formula
  desc "Terminal multiplexer for coding agents"
  homepage "https://github.com/quanticstudios/pitwall"
  version "0.6.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.6.3/pitwall_darwin_arm64.tar.gz"
      sha256 "ca461b1c946d0cb7739b6d4f76f3b48a1669b16b2cbccbb049249f9e176f8f17"
    end
    on_intel do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.6.3/pitwall_darwin_amd64.tar.gz"
      sha256 "deffa83e1e7f183b4ec4d00657b27e487036e19b0a4e230db650163db58e017e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.6.3/pitwall_linux_arm64.tar.gz"
      sha256 "2f06218ccab44c92fc0659a4bde0a21c6c17848284fd46d60ce1498cd5133162"
    end
    on_intel do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.6.3/pitwall_linux_amd64.tar.gz"
      sha256 "59c8319dcbc01027112a8a4c86c14ee492a9ea60ca19b54a2aab347b931d9512"
    end
  end

  def install
    bin.install "pitwall"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pitwall --version")
  end
end
