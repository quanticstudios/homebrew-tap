# Rendered by scripts/pkgrender in quanticstudios/pitwall for each release.
class Pitwall < Formula
  desc "Terminal multiplexer for coding agents"
  homepage "https://github.com/quanticstudios/pitwall"
  version "0.6.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.6.1/pitwall_darwin_arm64.tar.gz"
      sha256 "4a0cc0af99ada4f5dcc05b7bcbd65718481c6475212a84ea179b5d61c2fbf540"
    end
    on_intel do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.6.1/pitwall_darwin_amd64.tar.gz"
      sha256 "ae22d08eb2bc7e13258ba80ebb6b24bd07184f48b7ce193a8d3bde4cdf8d5fe9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.6.1/pitwall_linux_arm64.tar.gz"
      sha256 "4cc31091b1dd10c820c8a24073062110f7c415fabeb0b057189fd08317cf0c76"
    end
    on_intel do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.6.1/pitwall_linux_amd64.tar.gz"
      sha256 "97203c6ea7819157e40a5badfa0b65d769953c325fc7586e6031f48b11e56cab"
    end
  end

  def install
    bin.install "pitwall"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pitwall --version")
  end
end
