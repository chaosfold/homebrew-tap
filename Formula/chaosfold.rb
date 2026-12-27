class Chaosfold < Formula
  desc "Local-first long-term memory, workstreams, and live workbench for AI agents"
  homepage "https://chaosfold.dev"
  version "0.2.0"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    url "https://github.com/chaosfold/chaosfold/releases/download/v0.2.0/chaosfold-aarch64-apple-darwin.tar.xz"
    sha256 "ffecd79ee4f23bea53bdbbe9f800f4d7b3b725c305818b530c5c570b9c283fa0"
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/chaosfold/chaosfold/releases/download/v0.2.0/chaosfold-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "68bd7c2b32bec9cd6ea910df2714f6e46af554520d3973abbe58743345cf9180"
    else
      url "https://github.com/chaosfold/chaosfold/releases/download/v0.2.0/chaosfold-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "a8e8a4fca9c15ff6d31cc87d110b4ecd4bd02a7f2bc000e24b121b8e06768272"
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
