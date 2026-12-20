class Chaosfold < Formula
  desc "Local-first long-term memory, workstreams, and live workbench for AI agents"
  homepage "https://chaosfold.dev"
  version "0.1.3"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/chaosfold/chaosfold/releases/download/v0.1.3/chaosfold-aarch64-apple-darwin.tar.xz"
      sha256 "ee1a837a2991d4468e17e91dd28f72fc5f1bb2bd41c71f456d501a03f6c91ba5"
    else
      url "https://github.com/chaosfold/chaosfold/releases/download/v0.1.3/chaosfold-x86_64-apple-darwin.tar.xz"
      sha256 "2e2c5c7938a930b0970df8efa0a0ca7f6e9b57a8aca06acc7b52e54bfdf03b2b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/chaosfold/chaosfold/releases/download/v0.1.3/chaosfold-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "4185d0d0f1a712586add5c7e4d0cec17620bd7c6e83d1b6cfd24aab5e2d3843d"
    else
      url "https://github.com/chaosfold/chaosfold/releases/download/v0.1.3/chaosfold-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "aebcc3134d59bfddeb131f3867c757cef01afe1858e1ee7f1c2069b248e26fc8"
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
