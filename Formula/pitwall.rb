# Rendered by scripts/pkgrender in quanticstudios/pitwall for each release.
class Pitwall < Formula
  desc "Terminal multiplexer for coding agents"
  homepage "https://github.com/quanticstudios/pitwall"
  version "0.5.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.5.2/pitwall_darwin_arm64.tar.gz"
      sha256 "5a6d45bf57bec4389f1cdecdaa50402add2d8ba974444398ea3d297fd0e3762f"
    end
    on_intel do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.5.2/pitwall_darwin_amd64.tar.gz"
      sha256 "0e81474340516aea715c20f3756c0a1d1d6e337daea541ee442396f17b8cfd90"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.5.2/pitwall_linux_arm64.tar.gz"
      sha256 "45b476eaa2f11c0f92c7fdadbe8e287c1b3a8c3b484675230b8d6ed4e328e60a"
    end
    on_intel do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.5.2/pitwall_linux_amd64.tar.gz"
      sha256 "0f2c4f41c8d3a42f81bc0aacbcb76f3fbc96e668128c7d1d51d03f560471e456"
    end
  end

  def install
    bin.install "pitwall"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pitwall --version")
  end
end
