class Taptics < Formula
  desc "Trackpad gestures, window layouts and a hyper key in one menu bar app"
  homepage "https://github.com/noelruault/taptics"
  url "https://github.com/noelruault/taptics/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "facec633bcb04bd7a81965250889f5e46fdd96c1fe0e36168b2a8f402916b688"
  license "MIT"

  depends_on macos: :sonoma

  uses_from_macos "swift" => :build

  def install
    # Homebrew already runs the build in a sandbox, and SwiftPM cannot start a second one inside it.
    system "swift", "build", "--disable-sandbox", "-c", "release"
    system "scripts/bundle.sh", prefix

    # "open" gives the app its own identity. Started straight from a shell, it would use the terminal's permissions.
    (bin/"taptics").write <<~SH
      #!/bin/bash
      if [ $# -eq 0 ]; then
        exec open "#{opt_prefix}/Taptics.app"
      fi
      exec "#{opt_prefix}/Taptics.app/Contents/MacOS/taptics" "$@"
    SH
  end

  def caveats
    <<~EOS
      Start it with:

        taptics

      Taptics needs your permission to read key presses and to move windows.
      Its window opens until you allow that and lists the steps for your version of macOS.

      This build has an ad-hoc signature, so macOS treats every new version as a different app.
      After an upgrade, quit and reopen Taptics. If it waits for permission again, remove it
      from that list and allow it once more.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/taptics --version")
  end
end
