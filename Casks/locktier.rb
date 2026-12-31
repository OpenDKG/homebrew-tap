cask "locktier" do
  arch arm: "osx-arm64", intel: "osx-x64"
  version "1.5.1,35"

  sha256 arm:   "dfb302a8bb3afb20f975ae43e8145b3995eab778d8310ea3f6206bda4247ebd8",
         intel: "66cf0db625edb8661f7bd6a3091c726f55a8fa27d04634537c530c77d4bc37cf"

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
