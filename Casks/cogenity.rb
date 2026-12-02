cask "cogenity" do
  arch arm: "arm64", intel: "x64"
  version "0.42.0"
  sha256 arm: "5855de0d8f0033ad410d19681f45a32fd6c1275bf16dc4f32281995995c02e0b", intel: "1e114ac89e9f606c1591bb1946230cb2675b033f86a2038ba3c3340c793a8936"

  url "https://github.com/cogenityhq/cogenity/releases/download/v#{version}/cogenity-darwin-#{arch}"
  name "Cogenity"
  desc "Multi-account manager for Claude Code and Codex"
  homepage "https://cogenity.sh"

  depends_on macos: :ventura
  container type: :naked
  binary "cogenity-darwin-#{arch}", target: "cogenity"
end
