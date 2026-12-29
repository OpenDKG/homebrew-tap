class LocktierCli < Formula
  desc "Local-first 13-layer endpoint shield, AI agent & MCP guard, and AI Security Gateway CLI"
  homepage "https://opendkg.org/locktier/"
  version "1.4.0"
  license "GPL-3.0-or-later"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/OpenDKG/LockTier/releases/download/v1.4.0/locktier-cli-osx-arm64.tar.gz"
      sha256 "a9c9bd5af6280860635c4eaf96342caf161cf1265e0385ddb92e5c1a110df8c1"
    else
      url "https://github.com/OpenDKG/LockTier/releases/download/v1.4.0/locktier-cli-osx-x64.tar.gz"
      sha256 "e9b119bfa70794139317248ec2fa9e463ee7d1b6d1cc5cf9a2c448af1a4b9f2b"
    end
  end

  on_linux do
    url "https://github.com/OpenDKG/LockTier/releases/download/v1.4.0/locktier-cli-linux-x64.tar.gz"
    sha256 "49b4c021a2ec96daa58860f1ec2ac26e5bba84cd2b50c6c9814959fb39580ebb"
  end

  def install
    bin.install "locktier"
  end

  test do
    assert_match "1.4.0", shell_output("#{bin}/locktier version")
  end
end
