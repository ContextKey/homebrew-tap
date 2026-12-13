# Homebrew cask template. Put this file as Casks/contextkey.rb in `ContextKey/homebrew-tap`:
#   brew install --cask --no-quarantine ContextKey/tap/contextkey
cask "contextkey" do
  version "1.0.0"
  sha256 "5b1a7ee8e3966b467b95e9308f5449653085c8c7434a88da561fe1734205e4c9"

  url "https://github.com/ContextKey/ContextKey/releases/download/v#{version}/ContextKey-#{version}.zip"
  name "ContextKey"
  desc "Local-first memory, project tasks, and encrypted secrets vault for AI agents"
  homepage "https://contextkey.github.io"

  depends_on macos: ">= :ventura"

  app "ContextKey.app"
  binary "#{appdir}/ContextKey.app/Contents/Resources/contextkey-mcp"

  zap trash: "~/Library/Application Support/ContextKey"
end
