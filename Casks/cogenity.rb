cask "cogenity" do
  arch arm: "arm64", intel: "x64"
  version "0.41.18"
  sha256 arm: "5fa4f43ca496e793f3d59a7b9442be7930c5168fc720e660ee1ef57c936c414f", intel: "1dd1c0c6bf0d8b5be276721fe759cb50ea5d2e470efa2b7791672a8604115e92"

  url "https://github.com/cogenityhq/cogenity/releases/download/v#{version}/cogenity-darwin-#{arch}"
  name "Cogenity"
  desc "Multi-account manager for Claude Code and Codex"
  homepage "https://cogenity.sh"

  depends_on macos: :ventura
  container type: :naked
  binary "cogenity-darwin-#{arch}", target: "cogenity"
end
