cask "null-term" do
  arch arm: "arm64", intel: "x86_64"

  version "0.3.0"
  sha256 arm:   "e92bde50cbad144083b0f42ba6a52408654624980a2786414a4cab725bd030da",
         intel: "f20479f0ddb8b552cb87b01ec96fd408a1b7c31736f47bde4efdcceaea054beb"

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
