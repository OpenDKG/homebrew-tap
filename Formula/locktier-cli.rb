class LocktierCli < Formula
  desc "Local-first 13-layer endpoint shield, AI agent & MCP guard, and AI Security Gateway CLI"
  homepage "https://opendkg.org/locktier/"
  version "1.3.7"
  license "GPL-3.0-or-later"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/OpenDKG/LockTier/releases/download/v1.3.7/locktier-cli-osx-arm64.tar.gz"
      sha256 "9a02a1f44e1c2761b959c0f34a5afe2b163a407002d639d6572d78682940456e"
    else
      url "https://github.com/OpenDKG/LockTier/releases/download/v1.3.7/locktier-cli-osx-x64.tar.gz"
      sha256 "c1e761b2a54e60ff5a32ed5defa75602277ed386bb5dad348a394184bd22dacc"
    end
  end

  on_linux do
    url "https://github.com/OpenDKG/LockTier/releases/download/v1.3.7/locktier-cli-linux-x64.tar.gz"
    sha256 "5e87d3211d60e45db3098d7381e6124113b1e7d5c7dd9b078185a7a2a39f3fe8"
  end

  def install
    bin.install "locktier"
  end

  test do
    assert_match "1.3.7", shell_output("#{bin}/locktier version")
  end
end
