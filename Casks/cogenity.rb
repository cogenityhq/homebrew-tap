cask "cogenity" do
  arch arm: "arm64", intel: "x64"
  version "0.41.24"
  sha256 arm: "9e7502ddd4a2ec9e341cbfde7feddfd55e59dbd463a046be1cbe508aa30a13da", intel: "29e1166a7cbbd2d76c1432de6fa39cc00988d2fa52d2c68434a84ed90563ddd9"

  url "https://github.com/cogenityhq/cogenity/releases/download/v#{version}/cogenity-darwin-#{arch}"
  name "Cogenity"
  desc "Multi-account manager for Claude Code and Codex"
  homepage "https://cogenity.sh"

  depends_on macos: :ventura
  container type: :naked
  binary "cogenity-darwin-#{arch}", target: "cogenity"
end
