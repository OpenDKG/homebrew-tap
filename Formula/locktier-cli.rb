class LocktierCli < Formula
  desc "Local-first 13-layer endpoint shield, AI agent & MCP guard, and AI Security Gateway CLI"
  homepage "https://opendkg.org/locktier/"
  version "1.3.6"
  license "GPL-3.0-or-later"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/OpenDKG/LockTier/releases/download/v1.3.6/locktier-cli-osx-arm64.tar.gz"
      sha256 "78ca9d954acab6a5a9117e004827a66d84f896094ab5fcf573f1cc313ff977a7"
    else
      url "https://github.com/OpenDKG/LockTier/releases/download/v1.3.6/locktier-cli-osx-x64.tar.gz"
      sha256 "f08936c842c4fbcccb0d84f9021057e872bef46343ffc4eb4b5b0afaab73b5e6"
    end
  end

  on_linux do
    url "https://github.com/OpenDKG/LockTier/releases/download/v1.3.6/locktier-cli-linux-x64.tar.gz"
    sha256 "90f4fcc2657d632d5a4531a645ecfc76013a672c8feed66ba649fdf299a97f08"
  end

  def install
    bin.install "locktier"
  end

  test do
    assert_match "1.3.6", shell_output("#{bin}/locktier version")
  end
end
