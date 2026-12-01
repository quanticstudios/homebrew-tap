# Rendered by scripts/pkgrender in quanticstudios/pitwall for each release.
class Pitwall < Formula
  desc "Terminal multiplexer for coding agents"
  homepage "https://github.com/quanticstudios/pitwall"
  version "0.3.25"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.3.25/pitwall_darwin_arm64.tar.gz"
      sha256 "9065620f9ed53ca4ebc856c51751cebc7011e679228d9b42eab809b5c1e772e9"
    end
    on_intel do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.3.25/pitwall_darwin_amd64.tar.gz"
      sha256 "e8e812ac297d1804a7dd44df3eed6ecf5a2437aeaba14189e78579bbb5ed3621"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.3.25/pitwall_linux_arm64.tar.gz"
      sha256 "a40a06205cb7580cda53f091302c2bea935409293c3af1c9b9cf80c86f964d1a"
    end
    on_intel do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.3.25/pitwall_linux_amd64.tar.gz"
      sha256 "7774a6d359fda4f1c216508a35fce0e848ca51eb506ab9862cdffe5a5c6c48f3"
    end
  end

  def install
    bin.install "pitwall"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pitwall --version")
  end
end
