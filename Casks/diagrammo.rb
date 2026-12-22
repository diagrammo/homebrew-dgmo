cask "diagrammo" do
  version "0.78.0"
  sha256 "c8bdc789b852ae804bcab0e4bbf6b44f29bf7f09747dc0bc132ade6437d3afde"

  url "https://github.com/diagrammo/releases/releases/download/v#{version}/Diagrammo_#{version}_aarch64.dmg"
  name "Diagrammo"
  desc "Diagram authoring desktop app"
  homepage "https://diagrammo.app"

  livecheck do
    url "https://diagrammo.app/latest.json"
    strategy :json do |json|
      json["version"]&.delete_prefix("v")
    end
  end

  depends_on arch: :arm64
  depends_on macos: ">= :big_sur"

  app "Diagrammo.app"

  zap trash: [
    "~/.diagrammo",
    "~/Library/Application Support/com.diagrammo.app",
    "~/Library/Caches/com.diagrammo.app",
    "~/Library/Preferences/com.diagrammo.app.plist",
    "~/Library/Saved Application State/com.diagrammo.app.savedState",
  ]
end
