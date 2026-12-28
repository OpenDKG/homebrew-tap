class LocktierCli < Formula
  desc "Local-first 13-layer endpoint shield, AI agent & MCP guard, and AI Security Gateway CLI"
  homepage "https://opendkg.org/locktier/"
  version "1.3.8"
  license "GPL-3.0-or-later"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/OpenDKG/LockTier/releases/download/v1.3.8/locktier-cli-osx-arm64.tar.gz"
      sha256 "8433fd538748fae8ce076370483d8a26a62c2abdb0c6d73f3d0a82ae04aada47"
    else
      url "https://github.com/OpenDKG/LockTier/releases/download/v1.3.8/locktier-cli-osx-x64.tar.gz"
      sha256 "64b4e7a449b1868a99c4780344983998be0e19724d13172a6915688e2455e177"
    end
  end

  on_linux do
    url "https://github.com/OpenDKG/LockTier/releases/download/v1.3.8/locktier-cli-linux-x64.tar.gz"
    sha256 "4af8c56d1fe4c7297c19570c1734ee848460a084ac4c7762629a233450154ea5"
  end

  def install
    bin.install "locktier"
  end

  test do
    assert_match "1.3.8", shell_output("#{bin}/locktier version")
  end
end
