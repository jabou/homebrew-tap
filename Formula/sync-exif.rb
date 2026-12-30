class SyncExif < Formula
  desc "Apply camera metadata from XMP/XML sidecars to scanned film negatives"
  homepage "https://github.com/jabou/sync-exif"
  url "https://github.com/jabou/sync-exif/archive/refs/tags/v0.3.0.tar.gz"
  sha256 "8d580d7ea2b3514fd397893310a0aeb0a5d1c1ec19a86dc8d07ae59d38fa7d1a"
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
