class SyncExif < Formula
  desc "Apply camera metadata from XMP/XML sidecars to scanned film negatives"
  homepage "https://github.com/jabou/sync-exif"
  url "https://github.com/jabou/sync-exif/archive/refs/tags/v0.3.0.tar.gz"
  sha256 "8d8a76256344f7410be25f7320857c83ea2ada820f5781203800e66a25dc8934"
  license "MIT"

  depends_on "bash"
  depends_on "exiftool"

  def install
    bin.install "bin/sync-exif"
  end

  test do
    assert_match "sync-exif 0.3.0", shell_output("#{bin}/sync-exif --version")
  end
end
