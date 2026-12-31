cask "locktier" do
  arch arm: "osx-arm64", intel: "osx-x64"
  version "1.5.0,35"

  sha256 arm:   "e6bbfd80a03fe74d1f458170432c674fd4a4b13dd42d090ffd55f51fa9ae9a2b",
         intel: "57032d9da8401f47fc779eae501b9c6df26d270d700a5fa8db687e0cfcb542e7"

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
