class Engram < Formula
  desc "Personal Knowledge Augmentation System for AI coding agents"
  homepage "https://github.com/ymeiri/engram"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/ymeiri/engram/releases/download/v0.2.1/engram-0.2.1-aarch64-apple-darwin.tar.gz"
      sha256 "c68573dda7acfbbdb30de6042938672e2101c82be453b6be534b0aff51ac5145"
    end
    on_intel do
      url "https://github.com/ymeiri/engram/releases/download/v0.2.1/engram-0.2.1-x86_64-apple-darwin.tar.gz"
      sha256 "742e358830e6ed50cd9d94467e4f5aee8d16c560b645b35eaef847e499b98fb5"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/ymeiri/engram/releases/download/v0.2.1/engram-0.2.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "54d9749847551226309222eccc1f7ee629f34a7b4c4e967fb18285dcb84b490e"
    end
    on_arm do
      url "https://github.com/ymeiri/engram/releases/download/v0.2.1/engram-0.2.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "83ea8549194f19ad0e49f3517044f503d93bdbddbf3dcddbbc5dcb2ef880067a"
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
