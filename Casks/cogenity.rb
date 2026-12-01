cask "cogenity" do
  arch arm: "arm64", intel: "x64"
  version "0.41.23"
  sha256 arm: "4fccd95015a4742cb8cbb42dd0e0086c2b91888fcaabba23cc39f8101f3d1f6f", intel: "5f4865fd1464b1a832c9afc7fa09a6d246042271da98ccc803b44e88391fc46c"

  url "https://github.com/cogenityhq/cogenity/releases/download/v#{version}/cogenity-darwin-#{arch}"
  name "Cogenity"
  desc "Multi-account manager for Claude Code and Codex"
  homepage "https://cogenity.sh"

  depends_on macos: :ventura
  container type: :naked
  binary "cogenity-darwin-#{arch}", target: "cogenity"
end
