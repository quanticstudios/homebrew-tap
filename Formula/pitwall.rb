# Rendered by scripts/pkgrender in quanticstudios/pitwall for each release.
class Pitwall < Formula
  desc "Terminal multiplexer for coding agents"
  homepage "https://github.com/quanticstudios/pitwall"
  version "0.6.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.6.2/pitwall_darwin_arm64.tar.gz"
      sha256 "7bfa367244d288a332e089ca741fef212a24af83eb570788d82a2197c7678cd7"
    end
    on_intel do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.6.2/pitwall_darwin_amd64.tar.gz"
      sha256 "7641dfb82c18325dd156cb1ea477b13f1b9938090db4db453bf8d9cbe4130e00"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.6.2/pitwall_linux_arm64.tar.gz"
      sha256 "1d438c131c0bd5eeb1b716f1a345939b35ca76b6304164c1bce5726cb4e79796"
    end
    on_intel do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.6.2/pitwall_linux_amd64.tar.gz"
      sha256 "f9e013e365f1ed13be9b1b3357aa45e952ba077314c16275eb19920a2215af00"
    end
  end

  def install
    bin.install "pitwall"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pitwall --version")
  end
end
