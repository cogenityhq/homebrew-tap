cask "cogenity" do
  arch arm: "arm64", intel: "x64"
  version "0.41.17"
  sha256 arm: "934d77013f75b41bbfc4bd41cb394e82fdb4d1eb0c7072f9f38ebee3f9f6e80e", intel: "4638325ced36a35fea41ba4c87c35335696f759537a095b0e87c84b2c5c50971"

  url "https://github.com/cogenityhq/cogenity/releases/download/v#{version}/cogenity-darwin-#{arch}"
  name "Cogenity"
  desc "Multi-account manager for Claude Code and Codex"
  homepage "https://cogenity.sh"

  depends_on macos: :ventura
  container type: :naked
  binary "cogenity-darwin-#{arch}", target: "cogenity"
end
