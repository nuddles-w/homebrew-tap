class ClaudeSync < Formula
  desc "CLI tool to sync Claude Code configurations across machines"
  homepage "https://github.com/nuddles-w/claude-sync"
  version "0.1.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/nuddles-w/claude-sync/releases/download/v0.1.0/claude-sync-0.1.0-darwin-arm64.tar.gz"
      sha256 "f34cf100fd92061edc6b7ce842a3398b1f6c0968d2484b755932f68515b611d4"
    else
      url "https://github.com/nuddles-w/claude-sync/releases/download/v0.1.0/claude-sync-0.1.0-darwin-amd64.tar.gz"
      sha256 "3fba0fcdd5be784b29e82cdbe01b176a67935dcff495128c129336130e4a6335"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/nuddles-w/claude-sync/releases/download/v0.1.0/claude-sync-0.1.0-linux-amd64.tar.gz"
      sha256 "814e6a9c30aa3b67505195460572b8d6c5e2317afa080cedb1d8252eb29dbf00"
    end
  end

  def install
    if Hardware::CPU.arm?
      bin.install "claude-sync-darwin-arm64" => "claude-sync"
    else
      bin.install "claude-sync-darwin-amd64" => "claude-sync"
    end
  end

  test do
    system "#{bin}/claude-sync", "--help"
  end
end
