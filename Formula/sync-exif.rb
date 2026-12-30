class SyncExif < Formula
  desc "Apply camera metadata from XMP/XML sidecars to scanned film negatives"
  homepage "https://github.com/jabou/sync-exif"
  url "https://github.com/jabou/sync-exif/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "4af73bcefe651bdc072ddf994bcd95ddd781d7e1cdd4bfcfbaafe5def1fa8819"
  license "MIT"

  depends_on "bash"
  depends_on "exiftool"

  def install
    bin.install "bin/sync-exif"
  end

  test do
    assert_match "sync-exif 0.2.0", shell_output("#{bin}/sync-exif --version")
  end
end
