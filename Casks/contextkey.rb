# Homebrew cask template. Put this file as Casks/contextkey.rb in `ContextKey/homebrew-tap`:
#   brew install --cask --no-quarantine ContextKey/tap/contextkey
cask "contextkey" do
  version "4.4.0"
  sha256 "38c1d0304a9c2a23e7664d9fc4e1b35891bc97a113e2cbdf46a0d01da751a947"

  url "https://github.com/ContextKey/ContextKey/releases/download/v#{version}/ContextKey-#{version}.zip"
  name "ContextKey"
  desc "Local-first memory, project tasks, and encrypted secrets vault for AI agents"
  homepage "https://contextkey.github.io"

  depends_on macos: ">= :ventura"

  app "ContextKey.app"
  binary "#{appdir}/ContextKey.app/Contents/Resources/contextkey-mcp"

  zap trash: "~/Library/Application Support/ContextKey"
end
