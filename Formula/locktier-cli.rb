class LocktierCli < Formula
  desc "Local-first 13-layer endpoint shield, AI agent & MCP guard, and AI Security Gateway CLI"
  homepage "https://opendkg.org/locktier/"
  version "1.5.6"
  license "GPL-3.0-or-later"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/OpenDKG/LockTier/releases/download/v1.5.6/locktier-cli-osx-arm64.tar.gz"
      sha256 "acb4d154f1d041e3152c049600f69de2388366bc2d18eae89cf1583eee9b3be4"
    else
      url "https://github.com/OpenDKG/LockTier/releases/download/v1.5.6/locktier-cli-osx-x64.tar.gz"
      sha256 "f96aa8fde1b391ed86b20b574f28f92f5666b12a0dc0bfaf42c5c24dd219443f"
    end
  end

  on_linux do
    url "https://github.com/OpenDKG/LockTier/releases/download/v1.5.6/locktier-cli-linux-x64.tar.gz"
    sha256 "59f0fd3ad2f86b82b8d20c73955138df1fd17525d0dffbd436826dfd7d9860cf"
  end

  def install
    bin.install "locktier"
  end

  test do
    assert_match "1.5.6", shell_output("#{bin}/locktier version")
  end
end
