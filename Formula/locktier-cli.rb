class LocktierCli < Formula
  desc "Local-first 13-layer endpoint shield, AI agent & MCP guard, and AI Security Gateway CLI"
  homepage "https://opendkg.org/locktier/"
  version "1.5.3"
  license "GPL-3.0-or-later"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/OpenDKG/LockTier/releases/download/v1.5.3/locktier-cli-osx-arm64.tar.gz"
      sha256 "092974bd4253d3d0ec8c64e325c70640c371522662dd5e2136e5900c806257b4"
    else
      url "https://github.com/OpenDKG/LockTier/releases/download/v1.5.3/locktier-cli-osx-x64.tar.gz"
      sha256 "44b5053e7e98979b612360050564c2a6f547d6c98b1442596ba6232c43c5f86c"
    end
  end

  on_linux do
    url "https://github.com/OpenDKG/LockTier/releases/download/v1.5.3/locktier-cli-linux-x64.tar.gz"
    sha256 "a19ee5e89388ac63c55ff4a19a820d2ce16a691d553f5c12483b377f6873de79"
  end

  def install
    bin.install "locktier"
  end

  test do
    assert_match "1.5.3", shell_output("#{bin}/locktier version")
  end
end
