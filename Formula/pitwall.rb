# Rendered by scripts/pkgrender in quanticstudios/pitwall for each release.
class Pitwall < Formula
  desc "Terminal multiplexer for coding agents"
  homepage "https://github.com/quanticstudios/pitwall"
  version "0.6.9"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.6.9/pitwall_darwin_arm64.tar.gz"
      sha256 "382245a1659822587d48cd1fd663e66d74bb9cba9a335a36a704a2053488f796"
    end
    on_intel do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.6.9/pitwall_darwin_amd64.tar.gz"
      sha256 "447fd2df19ead21c83d0acd63c2ea9d10045bd3e96a72f200040b35317f39367"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.6.9/pitwall_linux_arm64.tar.gz"
      sha256 "4a8e20c14a06db88250c1ad671a389820068c9fdcddf6fc819c35ee42864885b"
    end
    on_intel do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.6.9/pitwall_linux_amd64.tar.gz"
      sha256 "2afb294054dbf26c601ebc45373147800f8535bee697e08601a4bef2b66a5862"
    end
  end

  def install
    bin.install "pitwall"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pitwall --version")
  end
end
