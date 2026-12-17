# Homebrew cask template. Put this file as Casks/contextkey.rb in `ContextKey/homebrew-tap`:
#   brew install --cask --no-quarantine ContextKey/tap/contextkey
cask "contextkey" do
  version "1.1.0"
  sha256 "daf9f7206183ccca9ba05e0acef8e5d2cf999a4c9d415df00708b5642b811dfe"

  url "https://github.com/ContextKey/ContextKey/releases/download/v#{version}/ContextKey-#{version}.zip"
  name "ContextKey"
  desc "Local-first memory, project tasks, and encrypted secrets vault for AI agents"
  homepage "https://contextkey.github.io"

  depends_on macos: ">= :ventura"

  app "ContextKey.app"
  binary "#{appdir}/ContextKey.app/Contents/Resources/contextkey-mcp"

  zap trash: "~/Library/Application Support/ContextKey"
end
