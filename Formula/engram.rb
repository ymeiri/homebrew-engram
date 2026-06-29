class Engram < Formula
  desc "Personal Knowledge Augmentation System for AI coding agents"
  homepage "https://github.com/ymeiri/engram"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/ymeiri/engram/releases/download/v0.2.3/engram-0.2.3-aarch64-apple-darwin.tar.gz"
      sha256 "14c294564f6d9774e378b6ef820573941b01a78fea7a4ec782b3e8cdb918ce8d"
    end
    on_intel do
      url "https://github.com/ymeiri/engram/releases/download/v0.2.3/engram-0.2.3-x86_64-apple-darwin.tar.gz"
      sha256 "fead50c4987cd8872a1f808453a259cddc5838d109c10b7ec4578f8d83134c94"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/ymeiri/engram/releases/download/v0.2.3/engram-0.2.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "01acea193a9817f7c87f9f0a8cb0c1fcae5ca01cd60cab3b5796e336272e9b1a"
    end
    on_arm do
      url "https://github.com/ymeiri/engram/releases/download/v0.2.3/engram-0.2.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "92ede347135f830376d60bc956aa84446d62e0c8bb04314128993a4a74ec7542"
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
