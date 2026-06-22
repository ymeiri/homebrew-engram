class Engram < Formula
  desc "Personal Knowledge Augmentation System for AI coding agents"
  homepage "https://github.com/ymeiri/engram"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/ymeiri/engram/releases/download/v0.2.0/engram-0.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "f117eb326a9edfe308fbb17d3b9d6115650107ae27abf71d81e5e93d2d2b0cfb"
    end
    on_intel do
      url "https://github.com/ymeiri/engram/releases/download/v0.2.0/engram-0.2.0-x86_64-apple-darwin.tar.gz"
      sha256 "76180d8107620e190a2bda6e3a076ad32cf369f862f2b9ca13acaaf9da3633a9"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/ymeiri/engram/releases/download/v0.2.0/engram-0.2.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "22a8f7f1d6db6db0c54713ed36ae049ade6dd8384c68fbee3b65485b7f00b5fe"
    end
    on_arm do
      url "https://github.com/ymeiri/engram/releases/download/v0.2.0/engram-0.2.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6fa0e073e6f00a13cf35d988900b1233b198bb1a0e5121af07530090ca9d3928"
    end
  end

  def install
    supported_arch = Hardware::CPU.arm? || Hardware::CPU.intel?

    if OS.mac?
      odie "engram #{version} Homebrew package supports Apple Silicon and Intel macOS only" unless supported_arch
    elsif OS.linux?
      odie "engram #{version} Homebrew package supports Linux x86_64 and ARM64 only" unless supported_arch
    else
      odie "engram #{version} Homebrew package supports macOS and Linux only"
    end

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
