class Ele < Formula
  desc "Cross-session memory for Claude Code"
  homepage "https://github.com/nicolaspearson/claude-ephant"
  version "1.7.0"

  on_macos do
    on_arm do
      url "https://github.com/nicolaspearson/claude-ephant/releases/download/v1.7.0/ele_darwin_arm64.tar.gz"
      sha256 "3933bef45725bde1b456cc5d8c348580ff10147cd50bd7e1043ba5da059c852f"
    end
    on_intel do
      url "https://github.com/nicolaspearson/claude-ephant/releases/download/v1.7.0/ele_darwin_amd64.tar.gz"
      sha256 "a1d19a0b6a6a23b0d8442c22346d1756c49319715c3f6a2625a306f8c35e0072"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nicolaspearson/claude-ephant/releases/download/v1.7.0/ele_linux_arm64.tar.gz"
      sha256 "6d61c929387d4f6c9e23faad97ab336aef22e323b897aacbdcf7a1cd2718cd25"
    end
    on_intel do
      url "https://github.com/nicolaspearson/claude-ephant/releases/download/v1.7.0/ele_linux_amd64.tar.gz"
      sha256 "b1d297a66e00b200dafbcf4c3307dc05327a1cec6ed4fda0c62d940ea321b2bc"
    end
  end

  def install
    bin.install "ele"
  end

  test do
    assert_equal "v#{version}", shell_output("#{bin}/ele version").strip
  end
end
