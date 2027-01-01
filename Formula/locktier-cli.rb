class LocktierCli < Formula
  desc "Local-first 13-layer endpoint shield, AI agent & MCP guard, and AI Security Gateway CLI"
  homepage "https://opendkg.org/locktier/"
  version "1.5.7"
  license "GPL-3.0-or-later"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/OpenDKG/LockTier/releases/download/v1.5.7/locktier-cli-osx-arm64.tar.gz"
      sha256 "45f2bd647f63f7b57fc79af62abd070a958df776c173741483fc3f070445e883"
    else
      url "https://github.com/OpenDKG/LockTier/releases/download/v1.5.7/locktier-cli-osx-x64.tar.gz"
      sha256 "3c0f25c95ef59d01b9d5f4421c16ec0c2bca668f2307ebc36af7b50a59ac9367"
    end
  end

  on_linux do
    url "https://github.com/OpenDKG/LockTier/releases/download/v1.5.7/locktier-cli-linux-x64.tar.gz"
    sha256 "5154b00f2a7c29b9fdc634b643fed4aad18ab964a727b134105d149cd25f74f1"
  end

  def install
    bin.install "locktier"
  end

  test do
    assert_match "1.5.7", shell_output("#{bin}/locktier version")
  end
end
