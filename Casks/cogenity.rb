cask "cogenity" do
  arch arm: "arm64", intel: "x64"
  version "0.41.29"
  sha256 arm: "eb9de3303b72418da1391c09973a6712f42edd616de4b1c66b231259163805bf", intel: "a33973c5e47355059a4007a3e6efa8ff0fbfefc7f3ceba66b248afd4515f97d1"

  url "https://github.com/cogenityhq/cogenity/releases/download/v#{version}/cogenity-darwin-#{arch}"
  name "Cogenity"
  desc "Multi-account manager for Claude Code and Codex"
  homepage "https://cogenity.sh"

  depends_on macos: :ventura
  container type: :naked
  binary "cogenity-darwin-#{arch}", target: "cogenity"
end
