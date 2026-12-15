# Rendered by scripts/pkgrender in quanticstudios/pitwall for each release.
class Pitwall < Formula
  desc "Terminal multiplexer for coding agents"
  homepage "https://github.com/quanticstudios/pitwall"
  version "0.5.8"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.5.8/pitwall_darwin_arm64.tar.gz"
      sha256 "417c08ca1ea91fcf75b565e579f5d0d61ef7726be618e0f5fda7ea592f6d53bc"
    end
    on_intel do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.5.8/pitwall_darwin_amd64.tar.gz"
      sha256 "152604f3c639ff694412b0289b9678c80f3b24130b774ef1dab9c212845174c4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.5.8/pitwall_linux_arm64.tar.gz"
      sha256 "d8a80c7c346f3e4b051af60f5053247f3a128ba592cdc7fda6396bc5bc950ad8"
    end
    on_intel do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.5.8/pitwall_linux_amd64.tar.gz"
      sha256 "29a9b1f6a311d24772fff3844ba1c3c9fc1fccd81094a2eaa2f3675652234590"
    end
  end

  def install
    bin.install "pitwall"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pitwall --version")
  end
end
