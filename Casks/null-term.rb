cask "null-term" do
  arch arm: "arm64", intel: "x86_64"

  version "0.1.1"
  sha256 arm:   "ff28362470fe6b4dc7b287badf7a1e3c57221a82c22fbab6d1ce6b49479b52d6",
         intel: "4dbae3aac5408e4255033d7194d029a0bacc84803a1a342d6bfbc178dd1a2a30"

  url "https://github.com/null-variable/null-term/releases/download/v#{version}/null-term-#{version}-#{arch}.dmg"
  name "null-term"
  desc "GPU-native terminal"
  homepage "https://github.com/null-variable/null-term"

  depends_on :macos

  app "null-term.app"

  zap trash: [
    "~/.config/null-term",
    "~/.local/state/null-term",
  ]
end
