# Rendered by scripts/pkgrender in quanticstudios/pitwall for each release.
class Pitwall < Formula
  desc "Terminal multiplexer for coding agents"
  homepage "https://github.com/quanticstudios/pitwall"
  version "0.6.18"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.6.18/pitwall_darwin_arm64.tar.gz"
      sha256 "12df00978fb7eb1e06109a5473fa32ea3eec4eebe9564d557b211c186f519eaa"
    end
    on_intel do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.6.18/pitwall_darwin_amd64.tar.gz"
      sha256 "e21bb10acf4300ebc6ec745349aa59b0cdf12eeca311e1577f2cbb2daee74967"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.6.18/pitwall_linux_arm64.tar.gz"
      sha256 "cf5bae0ac29f8aee94ad249b996394c592fc5775af8df3ab44759d63f584fd6d"
    end
    on_intel do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.6.18/pitwall_linux_amd64.tar.gz"
      sha256 "bb44c901e0f8d17ca5556dd79ef4bd288c9f781107349aba3b9779e10170dea4"
    end
  end

  def install
    bin.install "pitwall"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pitwall --version")
  end
end
