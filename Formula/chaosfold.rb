class Chaosfold < Formula
  desc "Local-first long-term memory, workstreams, and live workbench for AI agents"
  homepage "https://chaosfold.dev"
  version "0.1.2"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/chaosfold/chaosfold/releases/download/v0.1.2/chaosfold-aarch64-apple-darwin.tar.xz"
      sha256 "04d689934a2ea27f3ea3573abcc5651c2f28bd8bf376dce6088bf364d0158777"
    else
      url "https://github.com/chaosfold/chaosfold/releases/download/v0.1.2/chaosfold-x86_64-apple-darwin.tar.xz"
      sha256 "3f1b7453993dcce74669db0c9348e8880deb37fb3e879f0624b09fa99692310b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/chaosfold/chaosfold/releases/download/v0.1.2/chaosfold-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "0e1b2ed673fbf830697d3397c9bb79598872cb8ee02229b15664e98006ae05f6"
    else
      url "https://github.com/chaosfold/chaosfold/releases/download/v0.1.2/chaosfold-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "e9388a1255b982af9a29d1013feae6fa94b733c4e7828e935ef751174ae21a7a"
    end
  end

  def install
    bin.install "chaosfold"
  end

  def caveats
    <<~EOS
      Connect your coding agents:
        chaosfold install --claude --codex --cursor --antigravity
      Or try a disposable Workbench with zero system changes:
        chaosfold demo
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/chaosfold --version")
  end
end
