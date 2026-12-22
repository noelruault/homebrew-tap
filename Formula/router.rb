class Router < Formula
  desc "Runs a markdown checklist with Claude Code, picking a model per item"
  homepage "https://github.com/noelruault/router"
  url "https://github.com/noelruault/router/archive/refs/tags/v0.7.0.tar.gz"
  sha256 "a048ee3a456ff62224d90a0d03e3b682a93adb11c694aa91dfce07bdee3fb9ba"
  license all_of: ["MIT", "Apache-2.0"]

  depends_on "go" => :build

  def install
    system "go", "build", *std_go_args, "./cmd/router"
    # The difficulty rubric is adapted from an Apache-2.0 project, whose notice has to travel with the binary.
    doc.install "NOTICE", "LICENSE-Apache-2.0.txt"
    pkgshare.install "examples"
  end

  def caveats
    <<~EOS
      router runs Claude Code, which you install and log in to separately, and it spends
      your usage. To see what it would do without spending anything:

        router run plan.md -dry
    EOS
  end

  test do
    (testpath/"plan.md").write "- [ ] `fix-typo` [d1] fix a typo\n"
    assert_match "fix-typo", shell_output("#{bin}/router run plan.md -dry")
  end
end
