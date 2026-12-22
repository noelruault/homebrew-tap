# The hashes come from the release's own checksums.txt.
class Pixelize < Formula
  desc "Resize images and reduce their colors to a palette"
  homepage "https://github.com/noelruault/pixelize"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/noelruault/pixelize/releases/download/v0.1.0/pixelize_0.1.0_darwin_arm64.tar.gz"
      sha256 "142379fc2ba6d562741cba03dfb61ceda258598a90135bee22b267034776edbe"
    end
    on_intel do
      url "https://github.com/noelruault/pixelize/releases/download/v0.1.0/pixelize_0.1.0_darwin_amd64.tar.gz"
      sha256 "6763eb51c0e0600e35b734b5d7509f33d5e9665c217cb19085db625875e8314a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/noelruault/pixelize/releases/download/v0.1.0/pixelize_0.1.0_linux_arm64.tar.gz"
      sha256 "fb33e3f0dab5bf24cdb1b3c27b0c0d93f33987720b0f4328b2f182970b6accca"
    end
    on_intel do
      url "https://github.com/noelruault/pixelize/releases/download/v0.1.0/pixelize_0.1.0_linux_amd64.tar.gz"
      sha256 "8a79c97552f6750ae82c203265556fb006a531879dd28d4f8bfabce5909f0134"
    end
  end

  def install
    bin.install "pixelize"
  end

  test do
    # The 0.1.0 binary calls itself "dev", so the version number cannot be checked here.
    assert_match "pixelize", shell_output("#{bin}/pixelize version")
  end
end
