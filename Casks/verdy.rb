cask "verdy" do
  version "0.1.0"
  sha256 "e5f03cbb6bb1a9677b34da41097ba4bb36885039bc8785e25a13b8d2d860a02d"

  url "https://github.com/ernilambar/verdy/releases/download/v#{version}/Verdy-macos-arm64.zip"
  name "Verdy"
  desc "Fixes your grammar fast and makes your writing better"
  homepage "https://github.com/ernilambar/verdy"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Verdy.app"

  # The app is ad-hoc signed, not notarized; drop the quarantine flag so
  # Gatekeeper does not block the first launch.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Verdy.app"]
  end

  # Holds settings.json (including the API key) and window.json.
  zap trash: "~/Library/Application Support/net.nilambar.verdy"
end
