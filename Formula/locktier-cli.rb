class LocktierCli < Formula
  desc "Local-first 13-layer endpoint shield, AI agent & MCP guard, and AI Security Gateway CLI"
  homepage "https://opendkg.org/locktier/"
  version "1.5.0"
  license "GPL-3.0-or-later"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/OpenDKG/LockTier/releases/download/v1.5.0/locktier-cli-osx-arm64.tar.gz"
      sha256 "66e6b81b228c3d4aaac4943d9e19aa38ca224dcb0cb61577755cb35db892103b"
    else
      url "https://github.com/OpenDKG/LockTier/releases/download/v1.5.0/locktier-cli-osx-x64.tar.gz"
      sha256 "99b271660addc47c7f87c7d02435c49f4fc9ca75c84478d8f27bdea969f50da8"
    end
  end

  on_linux do
    url "https://github.com/OpenDKG/LockTier/releases/download/v1.5.0/locktier-cli-linux-x64.tar.gz"
    sha256 "691d2237e60d0c9bd2e9440150dabf0416ef73349ed0b84ca7a1d9b1609b3e4b"
  end

  def install
    bin.install "locktier"
  end

  test do
    assert_match "1.5.0", shell_output("#{bin}/locktier version")
  end
end
