cask "cogenity" do
  arch arm: "arm64", intel: "x64"
  version "0.41.25"
  sha256 arm: "7f5e4a133576270c47f5658079f2a24b0f31e447fee996007b5c442185b6a9e9", intel: "c8d4e092781c5c4c502a33dec47c4860587aa9bee332ed1f9b392d20c335badf"

  url "https://github.com/cogenityhq/cogenity/releases/download/v#{version}/cogenity-darwin-#{arch}"
  name "Cogenity"
  desc "Multi-account manager for Claude Code and Codex"
  homepage "https://cogenity.sh"

  depends_on macos: :ventura
  container type: :naked
  binary "cogenity-darwin-#{arch}", target: "cogenity"
end
