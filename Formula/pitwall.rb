# Rendered by scripts/pkgrender in quanticstudios/pitwall for each release.
class Pitwall < Formula
  desc "Terminal multiplexer for coding agents"
  homepage "https://github.com/quanticstudios/pitwall"
  version "0.3.21"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.3.21/pitwall_darwin_arm64.tar.gz"
      sha256 "5ceed0ce94f9bd009febd7279ca4fec4d458575d881ad535e27d8218547a9c43"
    end
    on_intel do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.3.21/pitwall_darwin_amd64.tar.gz"
      sha256 "1e79731419f64000e732d066e9c7b720de6d89d52dbc908890d689f5debb97d0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.3.21/pitwall_linux_arm64.tar.gz"
      sha256 "9e71658c141cb04e68cf4f84a0ec4f83e13a5af9fddd019aa3679935b09b78ec"
    end
    on_intel do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.3.21/pitwall_linux_amd64.tar.gz"
      sha256 "e113b0ba687158bf97ae6d3eae4e65419cec1b4c144ed36d98db7164387b0678"
    end
  end

  def install
    bin.install "pitwall"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pitwall --version")
  end
end
