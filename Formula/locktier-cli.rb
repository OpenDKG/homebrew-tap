class LocktierCli < Formula
  desc "Local-first 13-layer endpoint shield, AI agent & MCP guard, and AI Security Gateway CLI"
  homepage "https://opendkg.org/locktier/"
  version "1.3.5"
  license "GPL-3.0-or-later"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/OpenDKG/LockTier/releases/download/v1.3.5/locktier-cli-osx-arm64.tar.gz"
      sha256 "f662f7bc1d2a9e6432019084fe4f72d28a4f7b1a2dcdfd840a61725d0700fdfe"
    else
      url "https://github.com/OpenDKG/LockTier/releases/download/v1.3.5/locktier-cli-osx-x64.tar.gz"
      sha256 "6bbf13d41bb16db4b6a064c0f38b8f7d3d8e23755e477b59710da7e81c27e423"
    end
  end

  on_linux do
    url "https://github.com/OpenDKG/LockTier/releases/download/v1.3.5/locktier-cli-linux-x64.tar.gz"
    sha256 "af03cf033fe7006a3af2a1564b789f0ebdc64a3da2938282c650ba0fbaa3ffcb"
  end

  def install
    bin.install "locktier"
  end

  test do
    assert_match "1.3.5", shell_output("#{bin}/locktier version")
  end
end
