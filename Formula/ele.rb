class Ele < Formula
  desc "Cross-session memory for Claude Code"
  homepage "https://github.com/nicolaspearson/claude-ephant"
  version "1.10.0"

  on_macos do
    on_arm do
      url "https://github.com/nicolaspearson/claude-ephant/releases/download/v1.10.0/ele_darwin_arm64.tar.gz"
      sha256 "f85a3c18f19d4573cc5aa5fa4c61f5db433dd144542d5f9ff083c9ea9512fc1f"
    end
    on_intel do
      url "https://github.com/nicolaspearson/claude-ephant/releases/download/v1.10.0/ele_darwin_amd64.tar.gz"
      sha256 "8bd51be5a475f72c8f02cd549dd00da330831ea80e91b0c44ebc8b39e74dabf5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nicolaspearson/claude-ephant/releases/download/v1.10.0/ele_linux_arm64.tar.gz"
      sha256 "699abb1c95601a841725e692c0c27d75360da6ce3dc85131b8d5f8e9c41b2c56"
    end
    on_intel do
      url "https://github.com/nicolaspearson/claude-ephant/releases/download/v1.10.0/ele_linux_amd64.tar.gz"
      sha256 "d79b0b0effe6ec27f0fa4661c39783b43abd3e2bbd657a8c84785f361fd8b445"
    end
  end

  def install
    bin.install "ele"
  end

  test do
    assert_equal "v#{version}", shell_output("#{bin}/ele version").strip
  end
end
