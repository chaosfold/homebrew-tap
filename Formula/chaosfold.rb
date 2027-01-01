class Chaosfold < Formula
  desc "Local-first long-term memory, workstreams, and live workbench for AI agents"
  homepage "https://chaosfold.dev"
  version "0.2.1"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/chaosfold/chaosfold/releases/download/v0.2.1/chaosfold-aarch64-apple-darwin.tar.xz"
    sha256 "674f4311169b8585af4f17efc82e48c9e971de20839516ae38b066c8c116c02e"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/chaosfold/chaosfold/releases/download/v0.2.1/chaosfold-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "21e23ff611073bfc09837231863583f6db6dc0bb4059b4e8ba691b4f31984a68"
    else
      url "https://github.com/chaosfold/chaosfold/releases/download/v0.2.1/chaosfold-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "64ca6850e827ed8dce70093e285f925c2f2f351b13b09cf1e7b0931da7fda8e2"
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
