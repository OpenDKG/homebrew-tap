cask "locktier" do
  arch arm: "osx-arm64", intel: "osx-x64"
  version "1.5.6,35"

  sha256 arm:   "29ddb9577554f24af8fad3e8ed42b0d18fcd48aa4c9192b742d8ed79a31990f7",
         intel: "09e20c31e1ed9f7e677bae40ccdb32ae891c1cd9f2aeefc3d91f2d982e8aab4a"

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
