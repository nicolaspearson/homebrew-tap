class Ele < Formula
  desc "Cross-session memory for Claude Code"
  homepage "https://github.com/nicolaspearson/claude-ephant"
  version "1.9.0"

  on_macos do
    on_arm do
      url "https://github.com/nicolaspearson/claude-ephant/releases/download/v1.9.0/ele_darwin_arm64.tar.gz"
      sha256 "abd62f4ddaba2dfe3ee41bd334aa2b5d23fa5818247d0b64d41d134567847140"
    end
    on_intel do
      url "https://github.com/nicolaspearson/claude-ephant/releases/download/v1.9.0/ele_darwin_amd64.tar.gz"
      sha256 "fc79e962af319ba1c63d045b347c7952ac5e74520ac3e781a391185f9134da5b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nicolaspearson/claude-ephant/releases/download/v1.9.0/ele_linux_arm64.tar.gz"
      sha256 "d4377b78744536d284f512bd5f623a17798a73f33b445a892bcff8df5b0f1984"
    end
    on_intel do
      url "https://github.com/nicolaspearson/claude-ephant/releases/download/v1.9.0/ele_linux_amd64.tar.gz"
      sha256 "431d308a07dc7a04ad17617dbbb082785d08d1688f0f25121f19417b78246a8f"
    end
  end

  def install
    bin.install "ele"
  end

  test do
    assert_equal "v#{version}", shell_output("#{bin}/ele version").strip
  end
end
