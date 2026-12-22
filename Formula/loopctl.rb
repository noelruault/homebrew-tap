class Loopctl < Formula
  desc "Runs a coding agent over a backlog, one task at a time, until it is done"
  homepage "https://github.com/noelruault/loopctl"
  url "https://github.com/noelruault/loopctl/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "20ffb9826c907fb79b675a879270ca24fd81af855bc3f5fdf9bcf6452c107f53"
  license all_of: ["MIT", "Apache-2.0"]

  depends_on "go" => :build

  on_macos do
    # For gtimeout: without it a stuck cycle is never cut off.
    depends_on "coreutils"
  end

  def install
    # loopctl looks for loop-runner in its own directory.
    %w[loopctl loop-runner].each do |program|
      system "go", "build", *std_go_args(output: bin/program), "./cmd/#{program}"
    end
    # Part of the vendored router is adapted from an Apache-2.0 project, whose notice has to travel with the binary.
    doc.install "vendor/github.com/noelruault/router/NOTICE",
                "vendor/github.com/noelruault/router/LICENSE-Apache-2.0.txt"
    pkgshare.install "examples"
  end

  def caveats
    <<~EOS
      loopctl runs Claude Code unattended, so it spends your usage and lets the agent act
      without asking. Read the safety section before the first loop:

        https://github.com/noelruault/loopctl#readme
    EOS
  end

  test do
    ENV["LOOPCTL_HOME"] = testpath.to_s
    assert_match "subscribed loops", shell_output("#{bin}/loopctl list")
    assert_path_exists bin/"loop-runner"
  end
end
