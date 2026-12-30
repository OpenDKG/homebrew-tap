cask "locktier" do
  arch arm: "osx-arm64", intel: "osx-x64"
  version "1.4.1,34"

  sha256 arm:   "147d1576e642b299bd890225f7598d3ebf7864f9ee192c1e05c6f6faa2ab9845",
         intel: "175d615f2a6933ba14e70f54c44fd37e20ac842e594a5d794139b4e0311fa8e7"

  url "https://github.com/OpenDKG/LockTier/releases/download/v#{version.csv.first}/LockTier-#{version.csv.first}-#{version.csv.second}-#{arch}-adhoc.zip"
  name "LockTier"
  desc "Local-first 13-layer endpoint shield, AI agent & MCP guard, and AI Security Gateway"
  homepage "https://opendkg.org/locktier/"

  app "LockTier.app"
  caveats <<~EOS
    This build is ad-hoc signed while Apple Developer ID notarization is pending.
    If macOS Gatekeeper blocks first launch, run: xattr -dr com.apple.quarantine /Applications/LockTier.app
  EOS
end
