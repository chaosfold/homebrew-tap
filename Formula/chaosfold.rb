class Chaosfold < Formula
  desc "Local-first long-term memory, workstreams, and live workbench for AI agents"
  homepage "https://chaosfold.dev"
  version "0.1.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/chaosfold/chaosfold/releases/download/v0.1.0/chaosfold-aarch64-apple-darwin.tar.xz"
      sha256 "8d59718e84a870913e0aba0fbc2a2557c8682eac1ec29fcdc30aaae082b20b97"
    else
      url "https://github.com/chaosfold/chaosfold/releases/download/v0.1.0/chaosfold-x86_64-apple-darwin.tar.xz"
      sha256 "131e5d462672c968f22d18cfcbc858867d5bccc569c086703b9dfdacc230f69b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/chaosfold/chaosfold/releases/download/v0.1.0/chaosfold-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "d8dd20a099590598041115fce22bf73c698f185fdeffef3024a7e261743fb15c"
    else
      url "https://github.com/chaosfold/chaosfold/releases/download/v0.1.0/chaosfold-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "014a30f69942ef5616a9f12d4d67b08d94167ea17b4dee4ef676dd2fe475a268"
    end
  end

  def install
    bin.install "chaosfold"
  end

  service do
    run [opt_bin/"chaosfold", "serve"]
    keep_alive true
    log_path var/"log/chaosfold.log"
    error_log_path var/"log/chaosfold.log"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/chaosfold --version")
  end
end
