cask "locktier" do
  arch arm: "osx-arm64", intel: "osx-x64"
  version "1.5.2,35"

  sha256 arm:   "b486dd86f2a7b61d73094bbf9d66090763073368bed407952a78b2fa16137634",
         intel: "0af6b6c7b2fe8fc8e40013cf501db64ae224878232279bfd0fa32fc349504b45"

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
