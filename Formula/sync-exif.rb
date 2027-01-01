class SyncExif < Formula
  desc "Apply camera metadata from XMP/XML sidecars to scanned film negatives"
  homepage "https://github.com/jabou/sync-exif"
  url "https://github.com/jabou/sync-exif/archive/refs/tags/v0.4.0.tar.gz"
  sha256 "a4f58f6eb0aa0b14d4ab1dea144d520ec7007158a685d69ab5ca274ae2b12c1b"
  license "MIT"

  depends_on "bash"
  depends_on "exiftool"

  def install
    bin.install "bin/sync-exif"
  end

  test do
    assert_match "sync-exif 0.4.0", shell_output("#{bin}/sync-exif --version")
  end
end
