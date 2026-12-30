class SyncExif < Formula
  desc "Apply camera metadata from XMP/XML sidecars to scanned film negatives"
  homepage "https://github.com/jabou/sync-exif"
  url "https://github.com/jabou/sync-exif/archive/refs/tags/v0.3.0.tar.gz"
  sha256 "b59e046dde0bd2dd062334a649840c429d53305a275ed9d6f93ccb50ea7a9981"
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
