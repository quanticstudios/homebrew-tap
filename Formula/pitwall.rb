# Rendered by scripts/pkgrender in quanticstudios/pitwall for each release.
class Pitwall < Formula
  desc "Terminal multiplexer for coding agents"
  homepage "https://github.com/quanticstudios/pitwall"
  version "0.5.7"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.5.7/pitwall_darwin_arm64.tar.gz"
      sha256 "392f932514826648a89e4b481268cc3fc2bb681dbfffcee7514b724842fa238a"
    end
    on_intel do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.5.7/pitwall_darwin_amd64.tar.gz"
      sha256 "ad76d3b1a62697cbafa4f97e2641bafeeb61f071b25a5dd2b65b32d527c1bb2a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.5.7/pitwall_linux_arm64.tar.gz"
      sha256 "59ffce885de5d60af1b4e1e0f40e88efe06d9adab2e32fb1cc1604e57e759686"
    end
    on_intel do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.5.7/pitwall_linux_amd64.tar.gz"
      sha256 "a0f1d665a3fb394a2baa36c808cc0fecee4eb5000672fcfba2c7d210d07b9a3f"
    end
  end

  def install
    bin.install "pitwall"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pitwall --version")
  end
end
