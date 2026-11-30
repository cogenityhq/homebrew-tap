cask "cogenity" do
  arch arm: "arm64", intel: "x64"
  version "0.41.21"
  sha256 arm: "7d4f989bc59c68b217a1b0bd107820e7376c2cc557c65b9e10ae3eb708aabb08", intel: "ece0820713792115eed746a622a8d7fb7fb272a66d0e4ee90e9c2d3fe05a9914"

  url "https://github.com/cogenityhq/cogenity/releases/download/v#{version}/cogenity-darwin-#{arch}"
  name "Cogenity"
  desc "Multi-account manager for Claude Code and Codex"
  homepage "https://cogenity.sh"

  depends_on macos: :ventura
  container type: :naked
  binary "cogenity-darwin-#{arch}", target: "cogenity"
end
