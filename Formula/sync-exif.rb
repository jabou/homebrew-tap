class SyncExif < Formula
  desc "Apply camera metadata from XMP/XML sidecars to scanned film negatives"
  homepage "https://github.com/jabou/sync-exif"
  url "https://github.com/jabou/sync-exif/archive/refs/tags/v0.2.1.tar.gz"
  sha256 "f31b33759189a9309ff94fe55e9464d37bf3b3f281ed7ad5bf1205159e43ca51"
  license "MIT"

  depends_on "bash"
  depends_on "exiftool"

  def install
    bin.install "bin/sync-exif"
  end

  test do
    assert_match "sync-exif 0.2.1", shell_output("#{bin}/sync-exif --version")
  end
end
