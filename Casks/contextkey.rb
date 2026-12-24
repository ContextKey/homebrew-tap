# Homebrew cask template. Put this file as Casks/contextkey.rb in `ContextKey/homebrew-tap`:
#   brew install --cask --no-quarantine ContextKey/tap/contextkey
cask "contextkey" do
  version "4.3.0"
  sha256 "a7fa70e7a67297aa321bc5404909d853b12723e24b4b8fa1a78e90d23148c332"

  url "https://github.com/ContextKey/ContextKey/releases/download/v#{version}/ContextKey-#{version}.zip"
  name "ContextKey"
  desc "Local-first memory, project tasks, and encrypted secrets vault for AI agents"
  homepage "https://contextkey.github.io"

  depends_on macos: ">= :ventura"

  app "ContextKey.app"
  binary "#{appdir}/ContextKey.app/Contents/Resources/contextkey-mcp"

  zap trash: "~/Library/Application Support/ContextKey"
end
