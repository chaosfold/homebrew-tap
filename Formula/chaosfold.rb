class Chaosfold < Formula
  desc "Local-first long-term memory, workstreams, and live workbench for AI agents"
  homepage "https://chaosfold.dev"
  version "0.1.1"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/chaosfold/chaosfold/releases/download/v0.1.1/chaosfold-aarch64-apple-darwin.tar.xz"
      sha256 "cfac15c83d350a101380f5a8ea83c68efeded3503e96f7e3f18577675240fba2"
    else
      url "https://github.com/chaosfold/chaosfold/releases/download/v0.1.1/chaosfold-x86_64-apple-darwin.tar.xz"
      sha256 "74944e6a994412ab58e8da064c5ebf3f9c3083f2666261197cb9c4736931f352"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/chaosfold/chaosfold/releases/download/v0.1.1/chaosfold-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "b84cc597b9ac3d33a06b0a4bbae11ec2c4af6aba0373ea073b84f3d42651175e"
    else
      url "https://github.com/chaosfold/chaosfold/releases/download/v0.1.1/chaosfold-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "73f2ad8f4469044e977863a583bc6e15c7038c3f74072138797dfed22ec31888"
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
