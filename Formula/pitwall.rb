# Rendered by scripts/pkgrender in quanticstudios/pitwall for each release.
class Pitwall < Formula
  desc "Terminal multiplexer for coding agents"
  homepage "https://github.com/quanticstudios/pitwall"
  version "0.5.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.5.5/pitwall_darwin_arm64.tar.gz"
      sha256 "d995b9ea52b7ee6cb5250d984904fcaa72fbc2ffdfe5fbaaf6f8ac08715a1b7f"
    end
    on_intel do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.5.5/pitwall_darwin_amd64.tar.gz"
      sha256 "4598cf368d4688e273d5ab117040c3f9d40806471ed029ce3dee1d1b135550da"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.5.5/pitwall_linux_arm64.tar.gz"
      sha256 "20998fc361930fe0a587c23dca8e62150c8601640f4ff82c54f3df1bef8196d4"
    end
    on_intel do
      url "https://github.com/quanticstudios/pitwall/releases/download/v0.5.5/pitwall_linux_amd64.tar.gz"
      sha256 "0c020ab3fba140042d2b5995078862a63d179031c1ec6a217904b8e97f68db31"
    end
  end

  def install
    bin.install "pitwall"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pitwall --version")
  end
end
