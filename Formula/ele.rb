class Ele < Formula
  desc "Cross-session memory for Claude Code"
  homepage "https://github.com/nicolaspearson/claude-ephant"
  version "1.6.0"

  on_macos do
    on_arm do
      url "https://github.com/nicolaspearson/claude-ephant/releases/download/v1.6.0/ele_darwin_arm64.tar.gz"
      sha256 "26c9647a8ccb7c039d91ee42fc2a6f9d097ad80b4e789f27cbd119f75042de75"
    end
    on_intel do
      url "https://github.com/nicolaspearson/claude-ephant/releases/download/v1.6.0/ele_darwin_amd64.tar.gz"
      sha256 "d37e2a67d5cfc7313f3da5a7ccc95a036bc1165a36ae43320765147b4114e28c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nicolaspearson/claude-ephant/releases/download/v1.6.0/ele_linux_arm64.tar.gz"
      sha256 "fd2e7ded2fe6611b263965f16f836eeb28846b72073a9eabba370ad9dc996fcd"
    end
    on_intel do
      url "https://github.com/nicolaspearson/claude-ephant/releases/download/v1.6.0/ele_linux_amd64.tar.gz"
      sha256 "b5d9bba5786e61c09653fdc7e9737ffa244e47965fbfe0af9238a180f484b598"
    end
  end

  def install
    bin.install "ele"
  end

  test do
    assert_equal "v#{version}", shell_output("#{bin}/ele version").strip
  end
end
