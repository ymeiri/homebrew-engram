class Engram < Formula
  desc "Personal Knowledge Augmentation System for AI coding agents"
  homepage "https://github.com/ymeiri/engram"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/ymeiri/engram/releases/download/v0.2.2/engram-0.2.2-aarch64-apple-darwin.tar.gz"
      sha256 "770cc8c7cd33ee04a61c0e83c4ea7ec636bffce5858ffcc6dc0b5fc2d3ec9e08"
    end
    on_intel do
      url "https://github.com/ymeiri/engram/releases/download/v0.2.2/engram-0.2.2-x86_64-apple-darwin.tar.gz"
      sha256 "e49798ee3fa1d6e59b091649b052a578d0284676730fb421094c470111bc6278"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/ymeiri/engram/releases/download/v0.2.2/engram-0.2.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "474551c2f538883720906fc9302f08de7c019252767c60cd88302e1f6bb95de1"
    end
    on_arm do
      url "https://github.com/ymeiri/engram/releases/download/v0.2.2/engram-0.2.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5b70735461ef0f7ae599b30497d3581a013626ae0f9095c4711552b3ab43cefa"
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
