# Rendered by scripts/pkgrender in quanticstudios/pitwall for each release.
class Pitwall < Formula
  desc "Terminal multiplexer for coding agents"
  homepage "https://github.com/quanticstudios/pitwall"
  version "0.3.23"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.3.23/pitwall_darwin_arm64.tar.gz"
      sha256 "d67148521bac31fe8e0dac1b139a28bf5f93c681c5d2be73674072c2867355de"
    end
    on_intel do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.3.23/pitwall_darwin_amd64.tar.gz"
      sha256 "fd8a9d542dc5a5b518aa33f32488fea15f598a8a1b67db61f1e3ce8edef119e1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.3.23/pitwall_linux_arm64.tar.gz"
      sha256 "77347e704d5d092f23e6ef213400c1888911eb77f26eb2883f736b93b65a9a55"
    end
    on_intel do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.3.23/pitwall_linux_amd64.tar.gz"
      sha256 "e56d3a75737382c7e126531bf7d7d0c4e308cf96db20a344ca27f8a9462fb1f6"
    end
  end

  def install
    bin.install "pitwall"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pitwall --version")
  end
end
