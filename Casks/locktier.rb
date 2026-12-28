cask "locktier" do
  arch arm: "osx-arm64", intel: "osx-x64"
  version "1.3.7,31"

  sha256 arm:   "a80e1bc31af31d5425adb862a1f6b42d424e4de4a11407ceded008e558efda90",
         intel: "36332eb919eb79cfab6be5f31dfb4f1b57d4fdf24588b4edee0c295772569746"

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
