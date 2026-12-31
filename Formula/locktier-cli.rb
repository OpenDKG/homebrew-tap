class LocktierCli < Formula
  desc "Local-first 13-layer endpoint shield, AI agent & MCP guard, and AI Security Gateway CLI"
  homepage "https://opendkg.org/locktier/"
  version "1.5.5"
  license "GPL-3.0-or-later"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/OpenDKG/LockTier/releases/download/v1.5.5/locktier-cli-osx-arm64.tar.gz"
      sha256 "8c1d808364da44bf2343ae06132568bcaa6c2c9130bd43a63899ebca35c718a0"
    else
      url "https://github.com/OpenDKG/LockTier/releases/download/v1.5.5/locktier-cli-osx-x64.tar.gz"
      sha256 "fa01c624e6bed744ee3fb7dbf9795d7a6aad1b27962009babbb4aefd081b1832"
    end
  end

  on_linux do
    url "https://github.com/OpenDKG/LockTier/releases/download/v1.5.5/locktier-cli-linux-x64.tar.gz"
    sha256 "78818f495a184139b65becf7e63c56d1588f080188d643b74b18cd6795216dba"
  end

  def install
    bin.install "locktier"
  end

  test do
    assert_match "1.5.5", shell_output("#{bin}/locktier version")
  end
end
