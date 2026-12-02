cask "cogenity" do
  arch arm: "arm64", intel: "x64"
  version "0.41.26"
  sha256 arm: "a368588ea48a1552af6699d9c3ab696cb80631188001ebedf68910ef1fd622ac", intel: "e272531f71e96012ad0e9aeadd313a11b079ef8fb9b4f95c53a18ffe4fb37724"

  url "https://github.com/cogenityhq/cogenity/releases/download/v#{version}/cogenity-darwin-#{arch}"
  name "Cogenity"
  desc "Multi-account manager for Claude Code and Codex"
  homepage "https://cogenity.sh"

  depends_on macos: :ventura
  container type: :naked
  binary "cogenity-darwin-#{arch}", target: "cogenity"
end
