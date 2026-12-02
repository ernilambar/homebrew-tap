cask "tersy" do
  version "0.1.0"
  sha256 "220deba771c2bd5bc207f3b963645316f2649fd1cc84c32c4dbbb2a054e3e9b6"

  url "https://github.com/ernilambar/tersy/releases/download/v#{version}/Tersy-macos-arm64.zip"
  name "Tersy"
  desc "Simple app that fixes your grammar fast and makes your writing better"
  homepage "https://github.com/ernilambar/tersy"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Tersy.app"

  # The app is ad-hoc signed, not notarized; drop the quarantine flag so
  # Gatekeeper does not block the first launch.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Tersy.app"]
  end

  # Holds settings.json (including the API key) and window.json.
  zap trash: "~/Library/Application Support/net.nilambar.tersy"
end
