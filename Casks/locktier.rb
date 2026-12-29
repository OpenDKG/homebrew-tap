cask "locktier" do
  arch arm: "osx-arm64", intel: "osx-x64"
  version "1.4.0,33"

  sha256 arm:   "9ace05a6595e79691d5f3baa069c0ac901a453e8ccc9a97262876f223ef3c5a6",
         intel: "85f72fd42dfd4efe42247ec65ec2a5dabeb7d518cc03d4a92e7ecd60fbdc54df"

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
