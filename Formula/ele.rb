class Ele < Formula
  desc "Cross-session memory for Claude Code"
  homepage "https://github.com/nicolaspearson/claude-ephant"
  version "1.8.0"

  on_macos do
    on_arm do
      url "https://github.com/nicolaspearson/claude-ephant/releases/download/v1.8.0/ele_darwin_arm64.tar.gz"
      sha256 "41893fb2118b3d72b5e14b768a5cb956ee7be2d0e556980fc38ee66df9af3347"
    end
    on_intel do
      url "https://github.com/nicolaspearson/claude-ephant/releases/download/v1.8.0/ele_darwin_amd64.tar.gz"
      sha256 "b41134145b6ef3e73caf8a25c7698e90655820ac5765752c3080a37315ba2e2b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nicolaspearson/claude-ephant/releases/download/v1.8.0/ele_linux_arm64.tar.gz"
      sha256 "a67534e0c46a4d0cf8cc071d3adbea812704d51d315c58a517bf961a3a6b99d3"
    end
    on_intel do
      url "https://github.com/nicolaspearson/claude-ephant/releases/download/v1.8.0/ele_linux_amd64.tar.gz"
      sha256 "2bf88feb47a0c1caaa1ed40f46c9324f35c8bc918aea7e5d7d2112a43f91374e"
    end
  end

  def install
    bin.install "ele"
  end

  test do
    assert_equal "v#{version}", shell_output("#{bin}/ele version").strip
  end
end
