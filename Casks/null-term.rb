cask "null-term" do
  arch arm: "arm64", intel: "x86_64"

  version "0.2.0"
  sha256 arm:   "f3b529d90041916315b60b2265e20eb4081c67f6562b5b6df7cb051e654de673",
         intel: "e104440e83fb627e53238699cf2c876628ba816ff96a1fb364a8adc67e5f89f4"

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
