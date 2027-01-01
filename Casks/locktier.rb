cask "locktier" do
  arch arm: "osx-arm64", intel: "osx-x64"
  version "1.5.7,35"

  sha256 arm:   "a08b61c68f4181cd0318be9f677c8e9ae1db34eed30c6d75916b7a6c718f743a",
         intel: "b4f6d879b52f4e38257cd9e815a1d9558d7f0aeb9e6b2e0b85e8b314b2c2f5ef"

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
