cask "locktier" do
  arch arm: "osx-arm64", intel: "osx-x64"
  version "1.5.3,35"

  sha256 arm:   "3035497f1b544d265876b355c20d5a609d1d9498cde927e5f0ad7f67f65cf844",
         intel: "d2a539efd4b47953756a1b77d010ce63685f14ebee6c09b7c0dbfb248df2c0cd"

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
