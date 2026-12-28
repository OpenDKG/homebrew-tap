cask "locktier" do
  arch arm: "osx-arm64", intel: "osx-x64"
  version "1.3.8,32"

  sha256 arm:   "d5ca2b8db07800733b94d14a5cb4fb1a247a027823dd8bd7c16ec7b2f26a568c",
         intel: "4835bf4818b031b0ff4dc1217604490d8c4276a35bc01b3494324eff75f639c8"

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
