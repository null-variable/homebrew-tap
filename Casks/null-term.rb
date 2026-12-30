cask "null-term" do
  arch arm: "arm64", intel: "x86_64"

  version "0.1.0"
  sha256 arm:   "04f078c69391b2ad7e99b9a53bf9ca83afe4392f163ee154134395911ab19569",
         intel: "fcbf7dcf17e3269ee2512bcb6b23af3fa3cbe4556c92a4ae8765fac2e6b6f84a"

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
