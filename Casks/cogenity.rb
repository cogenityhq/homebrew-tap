cask "cogenity" do
  arch arm: "arm64", intel: "x64"
  version "0.41.22"
  sha256 arm: "764c96d3650fc55a13232e6cfd58bd30939f064ec1f05e1dfb0afd8b66de222c", intel: "330c5663e7520d1bbc2f68f0a7f9bfaafe529129961bcfdd2b1c4f3cd8cc3485"

  url "https://github.com/cogenityhq/cogenity/releases/download/v#{version}/cogenity-darwin-#{arch}"
  name "Cogenity"
  desc "Multi-account manager for Claude Code and Codex"
  homepage "https://cogenity.sh"

  depends_on macos: :ventura
  container type: :naked
  binary "cogenity-darwin-#{arch}", target: "cogenity"
end
