cask "cogenity" do
  arch arm: "arm64", intel: "x64"
  version "0.41.27"
  sha256 arm: "bbf32e6b14273b6ccc229eb1f5a267e64c84667db5dd4491e49121ea403b6eaf", intel: "d79288eb997a8f6757644f35938705f4faa823dd12a45c4866dca5ce26128e7f"

  url "https://github.com/cogenityhq/cogenity/releases/download/v#{version}/cogenity-darwin-#{arch}"
  name "Cogenity"
  desc "Multi-account manager for Claude Code and Codex"
  homepage "https://cogenity.sh"

  depends_on macos: :ventura
  container type: :naked
  binary "cogenity-darwin-#{arch}", target: "cogenity"
end
