# Rendered by scripts/pkgrender in quanticstudios/pitwall for each release.
class Pitwall < Formula
  desc "Terminal multiplexer for coding agents"
  homepage "https://github.com/quanticstudios/pitwall"
  version "0.5.6"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.5.6/pitwall_darwin_arm64.tar.gz"
      sha256 "0312962474baedcd471f1b5114b82964c582e1dcbaa656c25b5f26389d220aee"
    end
    on_intel do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.5.6/pitwall_darwin_amd64.tar.gz"
      sha256 "334a6413479f985a1b9e9fb5a476d51d809ff9c9dd108c82199945c5ae49e11a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.5.6/pitwall_linux_arm64.tar.gz"
      sha256 "803128f746286005159ee1f115ad2ee4233900ec2986c7ad77bfcbcfb8d03bb8"
    end
    on_intel do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.5.6/pitwall_linux_amd64.tar.gz"
      sha256 "455289de012fdbf4af271cbec27bcb65ae1af5964c80e9c7faf366b6ce89ff5b"
    end
  end

  def install
    bin.install "pitwall"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pitwall --version")
  end
end
