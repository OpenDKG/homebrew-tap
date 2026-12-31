cask "locktier" do
  arch arm: "osx-arm64", intel: "osx-x64"
  version "1.5.5,35"

  sha256 arm:   "eec1b174314aee49840159528f3f59dd0758d8e9406560f48a06436e3fda446f",
         intel: "1850904f91f9bbc2287b6ea82a3a1666cc47ad5d97248fdb031aa1a583d8f79b"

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
