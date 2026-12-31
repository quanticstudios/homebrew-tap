# Rendered by scripts/pkgrender in quanticstudios/pitwall for each release.
class Pitwall < Formula
  desc "Terminal multiplexer for coding agents"
  homepage "https://github.com/quanticstudios/pitwall"
  version "0.6.16"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.6.16/pitwall_darwin_arm64.tar.gz"
      sha256 "d1a2d32c346fdc296eec46987ff0021cb3b25cd8c5e39a152f8bc425c65fa621"
    end
    on_intel do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.6.16/pitwall_darwin_amd64.tar.gz"
      sha256 "722ae5bdddf0c3edc674a394d807ebc0aa3f8d795c2c9ffa66df235f97619df8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.6.16/pitwall_linux_arm64.tar.gz"
      sha256 "b0d400f76241427efff39e4dcf707e8fa5b0b95080f90bf282ef604f9e82e6c2"
    end
    on_intel do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.6.16/pitwall_linux_amd64.tar.gz"
      sha256 "e08068d4734402ad4198d7bfd83b44fcabe11e6ac8d4a362fa0cc941198de770"
    end
  end

  def install
    bin.install "pitwall"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pitwall --version")
  end
end
