class LocktierCli < Formula
  desc "Local-first 13-layer endpoint shield, AI agent & MCP guard, and AI Security Gateway CLI"
  homepage "https://opendkg.org/locktier/"
  version "1.5.2"
  license "GPL-3.0-or-later"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/OpenDKG/LockTier/releases/download/v1.5.2/locktier-cli-osx-arm64.tar.gz"
      sha256 "ff08cf3c0024d63669ee7128964e7b0c85d5375537fb0aa73267fe619a1cb122"
    else
      url "https://github.com/OpenDKG/LockTier/releases/download/v1.5.2/locktier-cli-osx-x64.tar.gz"
      sha256 "bed0c3adc68fae6ee312991e9584ffa16799c44268ec8721ce7d372f41e88a22"
    end
  end

  on_linux do
    url "https://github.com/OpenDKG/LockTier/releases/download/v1.5.2/locktier-cli-linux-x64.tar.gz"
    sha256 "2122adc54719f6ebd1243a159ad45b2f05a2640e10a7dc51da7280f5aa297249"
  end

  def install
    bin.install "locktier"
  end

  test do
    assert_match "1.5.2", shell_output("#{bin}/locktier version")
  end
end
