class LocktierCli < Formula
  desc "Local-first 13-layer endpoint shield, AI agent & MCP guard, and AI Security Gateway CLI"
  homepage "https://opendkg.org/locktier/"
  version "1.4.1"
  license "GPL-3.0-or-later"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/OpenDKG/LockTier/releases/download/v1.4.1/locktier-cli-osx-arm64.tar.gz"
      sha256 "25be00ed28d84b91dfa5a1427297cee0b3c5633e39f5024d41903704be314046"
    else
      url "https://github.com/OpenDKG/LockTier/releases/download/v1.4.1/locktier-cli-osx-x64.tar.gz"
      sha256 "25a6fbaa2a84672ecabea1759861c7f959908b0da249c885cc52b6344c90d404"
    end
  end

  on_linux do
    url "https://github.com/OpenDKG/LockTier/releases/download/v1.4.1/locktier-cli-linux-x64.tar.gz"
    sha256 "c81042ed48e7eec16e6a716baa296d6ec6803cfda716294d2ec6e72ed2c1e491"
  end

  def install
    bin.install "locktier"
  end

  test do
    assert_match "1.4.1", shell_output("#{bin}/locktier version")
  end
end
