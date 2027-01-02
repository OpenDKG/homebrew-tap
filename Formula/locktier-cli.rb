class LocktierCli < Formula
  desc "Local-first 13-layer endpoint shield, AI agent & MCP guard, and AI Security Gateway CLI"
  homepage "https://opendkg.org/locktier/"
  version "1.5.8"
  license "GPL-3.0-or-later"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/OpenDKG/LockTier/releases/download/v1.5.8/locktier-cli-osx-arm64.tar.gz"
      sha256 "52a8bb80c5ccf526acf176c10e147df42e3e37b8a9ab80dc9406d0a61ac86bfb"
    else
      url "https://github.com/OpenDKG/LockTier/releases/download/v1.5.8/locktier-cli-osx-x64.tar.gz"
      sha256 "aad7cd63531465e907dd3bc1a810a3f2a57d64634bf747ef2159be57fa506d72"
    end
  end

  on_linux do
    url "https://github.com/OpenDKG/LockTier/releases/download/v1.5.8/locktier-cli-linux-x64.tar.gz"
    sha256 "e0b8c3d792cf9c2a00ba0ccfe888f08dfd8d19f6e266adf508917f67210cb497"
  end

  def install
    bin.install "locktier"
  end

  test do
    assert_match "1.5.8", shell_output("#{bin}/locktier version")
  end
end
