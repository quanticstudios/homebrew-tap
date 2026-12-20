# Rendered by scripts/pkgrender in quanticstudios/pitwall for each release.
class Pitwall < Formula
  desc "Terminal multiplexer for coding agents"
  homepage "https://github.com/quanticstudios/pitwall"
  version "0.6.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.6.5/pitwall_darwin_arm64.tar.gz"
      sha256 "728017c2ea917bb94c17ebe25d3f7a82b4735605d832cf497fe2e163ed1a173e"
    end
    on_intel do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.6.5/pitwall_darwin_amd64.tar.gz"
      sha256 "62a7c708302359b78ce90eb4f1fbdd33d5220854b437ad98ef36720eb98ba5ba"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.6.5/pitwall_linux_arm64.tar.gz"
      sha256 "4121124b7b0b05463969b5e7072906dc37683e1345f6e3c4dab63844a776b689"
    end
    on_intel do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.6.5/pitwall_linux_amd64.tar.gz"
      sha256 "5d62b6b64c7a1b54d15e0ea8a59872f3f48e2e669243d100917d10d569aeb2d7"
    end
  end

  def install
    bin.install "pitwall"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pitwall --version")
  end
end
