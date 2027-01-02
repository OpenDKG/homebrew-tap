cask "locktier" do
  arch arm: "osx-arm64", intel: "osx-x64"
  version "1.5.8,35"

  sha256 arm:   "7d5925fb0f80c8107e2270975b3c5977b94ef93363afeda7dd9e5caa211ca740",
         intel: "63f529338930961d2ff4693e8d43ce7186df5aac3da328345b92d792c4e60ce0"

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
