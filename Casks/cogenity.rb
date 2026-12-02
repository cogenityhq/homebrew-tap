cask "cogenity" do
  arch arm: "arm64", intel: "x64"
  version "0.41.28"
  sha256 arm: "9c734b4df23b6373e55100fcea8c75ee8587fdf39084d8938a1b5d9f76dc0699", intel: "fc642484032a45d578949ade61f3649909129c4de99f95d7ab77617b43c1fc95"

  url "https://github.com/cogenityhq/cogenity/releases/download/v#{version}/cogenity-darwin-#{arch}"
  name "Cogenity"
  desc "Multi-account manager for Claude Code and Codex"
  homepage "https://cogenity.sh"

  depends_on macos: :ventura
  container type: :naked
  binary "cogenity-darwin-#{arch}", target: "cogenity"
end
