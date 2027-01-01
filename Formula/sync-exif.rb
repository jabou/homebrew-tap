class SyncExif < Formula
  desc "Apply camera metadata from XMP/XML sidecars to scanned film negatives"
  homepage "https://github.com/jabou/sync-exif"
  url "https://github.com/jabou/sync-exif/archive/refs/tags/v0.4.1.tar.gz"
  sha256 "619848842be68fd3ba212c43eefce889e833f1162a9681e79fbde4db9cc1fc66"
  license "MIT"

  depends_on "bash"
  depends_on "exiftool"

  def install
    bin.install "bin/sync-exif"
  end

  test do
    assert_match "sync-exif 0.4.1", shell_output("#{bin}/sync-exif --version")
  end
end
