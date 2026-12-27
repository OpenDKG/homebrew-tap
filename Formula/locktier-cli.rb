class LocktierCli < Formula
  desc "Local-first 13-layer endpoint shield, AI agent & MCP guard, and AI Security Gateway CLI"
  homepage "https://opendkg.org/locktier/"
  version "1.3.4"
  license "GPL-3.0-or-later"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/OpenDKG/LockTier/releases/download/v1.3.4/locktier-cli-osx-arm64.tar.gz"
      sha256 "1a02e5cf0ce42132fabf671b260b1f7f2474f46f43a1ad7a7a2783193aa588ae"
    else
      url "https://github.com/OpenDKG/LockTier/releases/download/v1.3.4/locktier-cli-osx-x64.tar.gz"
      sha256 "6e50d04b353620c59c5f002041321204025d68ddd8315c5ef49624394cf25c5a"
    end
  end

  on_linux do
    url "https://github.com/OpenDKG/LockTier/releases/download/v1.3.4/locktier-cli-linux-x64.tar.gz"
    sha256 "dc982cbaefffb90f048c17047978042b9403b24da07e3ec36e1a695d68d891f7"
  end

  def install
    bin.install "locktier"
  end

  test do
    assert_match "1.3.4", shell_output("#{bin}/locktier version")
  end
end
