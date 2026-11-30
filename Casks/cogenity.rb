cask "cogenity" do
  arch arm: "arm64", intel: "x64"
  version "0.41.20"
  sha256 arm: "9711bd9c34f7751a5ac1d5b520b5b4999b3aab1f3af189e4d96cdf6697c96f8f", intel: "c7f1973b39a2bf43caf45b3e149ca779872a0735ed98dcacc27197040020664d"

  url "https://github.com/cogenityhq/cogenity/releases/download/v#{version}/cogenity-darwin-#{arch}"
  name "Cogenity"
  desc "Multi-account manager for Claude Code and Codex"
  homepage "https://cogenity.sh"

  depends_on macos: :ventura
  container type: :naked
  binary "cogenity-darwin-#{arch}", target: "cogenity"
end
