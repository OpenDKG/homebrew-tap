class LocktierCli < Formula
  desc "Local-first 13-layer endpoint shield, AI agent & MCP guard, and AI Security Gateway CLI"
  homepage "https://opendkg.org/locktier/"
  version "1.5.1"
  license "GPL-3.0-or-later"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/OpenDKG/LockTier/releases/download/v1.5.1/locktier-cli-osx-arm64.tar.gz"
      sha256 "48eb496b37bb61a562cd189278972ae1c5cd324e5585d576af33e2c566005709"
    else
      url "https://github.com/OpenDKG/LockTier/releases/download/v1.5.1/locktier-cli-osx-x64.tar.gz"
      sha256 "f168832a8f125bde6faa76696f418d27d0ebf47dc856e99d7d5654718ebeb758"
    end
  end

  on_linux do
    url "https://github.com/OpenDKG/LockTier/releases/download/v1.5.1/locktier-cli-linux-x64.tar.gz"
    sha256 "8049ee095081a67f2bf755cfec745dd61cb774c2fcd434a60238ade2076f2f96"
  end

  def install
    bin.install "locktier"
  end

  test do
    assert_match "1.5.1", shell_output("#{bin}/locktier version")
  end
end
