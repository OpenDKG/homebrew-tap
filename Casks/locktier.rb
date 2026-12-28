cask "locktier" do
  arch arm: "osx-arm64", intel: "osx-x64"
  version "1.3.5,29"

  sha256 arm:   "82d70a6a278e4fc51eed443e733ed5190c38d25aa922f34bc14e0331335fc7b3",
         intel: "399aef3a6ff49d25724baa142c9baff9f50656aedf0f86dbff12a8f012968edd"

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
