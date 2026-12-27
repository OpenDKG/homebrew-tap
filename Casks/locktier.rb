cask "locktier" do
  arch arm: "osx-arm64", intel: "osx-x64"
  version "1.3.4,28"

  sha256 arm:   "25b285614393cc63a98980697b605288e31083e5ba5eeb95d9458c3b9371f526",
         intel: "b1b0b7e4149a42d25a919ee32fd854897e22c6735c2acf920e9d30114d8c382f"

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
