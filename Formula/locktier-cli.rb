class LocktierCli < Formula
  desc "Local-first 13-layer endpoint shield, AI agent & MCP guard, and AI Security Gateway CLI"
  homepage "https://opendkg.org/locktier/"
  version "1.5.4"
  license "GPL-3.0-or-later"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/OpenDKG/LockTier/releases/download/v1.5.4/locktier-cli-osx-arm64.tar.gz"
      sha256 "a20ea510202514218e597e29d12b34460099b8f6c7bf127c1bbd49a47bcae5c5"
    else
      url "https://github.com/OpenDKG/LockTier/releases/download/v1.5.4/locktier-cli-osx-x64.tar.gz"
      sha256 "6a54a5ec4a2729d8c2483446e0894da96cc093360860216fe48743afa73f49a0"
    end
  end

  on_linux do
    url "https://github.com/OpenDKG/LockTier/releases/download/v1.5.4/locktier-cli-linux-x64.tar.gz"
    sha256 "4dbf9c95b17ad7716da203f6df5a6262bff23e063515a4103119195d25d4d85b"
  end

  def install
    bin.install "locktier"
  end

  test do
    assert_match "1.5.4", shell_output("#{bin}/locktier version")
  end
end
