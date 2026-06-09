class Engram < Formula
  desc "Personal Knowledge Augmentation System for AI coding agents"
  homepage "https://github.com/ymeiri/engram"
  url "https://github.com/ymeiri/engram/releases/download/v0.2.0-beta.2/engram-0.2.0-beta.2-aarch64-apple-darwin.tar.gz"
  sha256 "40cf83e4bbe7735d87012e386b148f8b4ed4e130b69947a5de65d8134758b8be"
  license "Apache-2.0"
  depends_on arch: :arm64

  def install
    odie "engram #{version} Homebrew beta currently supports macOS only" if OS.linux?
    odie "engram #{version} Homebrew beta currently supports Apple Silicon only" unless Hardware::CPU.arm?

    bin.install "engram"
    prefix.install "README.md", "CHANGELOG.md", "LICENSE", "RELEASE_NOTES.md", "MANIFEST.json"
  end

  def caveats
    <<~EOS
      First run:
        engram warmup embeddings
        engram init
        engram setup

      Restart your agent after writing setup files, then ask it to run orient.
    EOS
  end

  test do
    assert_match "engram #{version}", shell_output("#{bin/"engram"} --version")
    system bin/"engram", "harness", "status", "--harness", "codex", "--root", testpath
  end
end
