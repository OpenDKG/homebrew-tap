cask "locktier" do
  arch arm: "osx-arm64", intel: "osx-x64"
  version "1.3.6,30"

  sha256 arm:   "e73fa608813acf49b7bd4801d2fa408ac85613434413a56c48736a317401e637",
         intel: "49d08b7d848799e16066442dc2f6fc197c61d1507216a5136960e7fe711820a9"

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
