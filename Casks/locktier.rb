cask "locktier" do
  arch arm: "osx-arm64", intel: "osx-x64"
  version "1.5.4,35"

  sha256 arm:   "a5fa31950866ffd52304b9db72857da29a0be199612822ca12452bdfbb79ad3e",
         intel: "262bc799ef08b0087d6538b5b29f1ad8cf2452f7a3821076bdf64c2c1c51fe9d"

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
