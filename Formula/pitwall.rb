# Rendered by scripts/pkgrender in quanticstudios/pitwall for each release.
class Pitwall < Formula
  desc "Terminal multiplexer for coding agents"
  homepage "https://github.com/quanticstudios/pitwall"
  version "0.6.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.6.4/pitwall_darwin_arm64.tar.gz"
      sha256 "16a210df128e5392de220aca0a087bcba75fe356b8a6e71088de0eae5399cca3"
    end
    on_intel do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.6.4/pitwall_darwin_amd64.tar.gz"
      sha256 "2ee577bee8b4271ed2067e14e4b9cf5ad5074a09a146b9bd270e59cfa9bf1fc7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.6.4/pitwall_linux_arm64.tar.gz"
      sha256 "9d090f696970acb1f647e0924610662cf282b501096ab0cd5aa7785e4c69ba4f"
    end
    on_intel do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.6.4/pitwall_linux_amd64.tar.gz"
      sha256 "3189a6355f2b5ade052fbe1fc41813025bab516ee53ac173d1cd14111219f316"
    end
  end

  def install
    bin.install "pitwall"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pitwall --version")
  end
end
