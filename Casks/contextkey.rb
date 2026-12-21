# Homebrew cask template. Put this file as Casks/contextkey.rb in `ContextKey/homebrew-tap`:
#   brew install --cask --no-quarantine ContextKey/tap/contextkey
cask "contextkey" do
  version "2.1.0"
  sha256 "0a552482762d7e8ccef4f3cc35b760dbd7bde4b42e287fd2257e556f983b48c8"

  url "https://github.com/ContextKey/ContextKey/releases/download/v#{version}/ContextKey-#{version}.zip"
  name "ContextKey"
  desc "Local-first memory, project tasks, and encrypted secrets vault for AI agents"
  homepage "https://contextkey.github.io"

  depends_on macos: ">= :ventura"

  app "ContextKey.app"
  binary "#{appdir}/ContextKey.app/Contents/Resources/contextkey-mcp"

  zap trash: "~/Library/Application Support/ContextKey"
end
