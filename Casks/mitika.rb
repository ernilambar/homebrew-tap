cask "mitika" do
  version "0.1.0"
  sha256 "0e67710c94fbf5cfc0ace5360a9ef9a722d26d65e2909fd67bf77f5d9295fc44"

  url "https://github.com/ernilambar/mitika/releases/download/v#{version}/Mitika-macos-arm64.zip"
  name "Mitika"
  desc "Nepali date and calendar in the menu bar"
  homepage "https://github.com/ernilambar/mitika"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Mitika.app"

  # The app is ad-hoc signed, not notarized; drop the quarantine flag so
  # Gatekeeper does not block the first launch.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Mitika.app"]
  end

  zap trash: [
    "~/Library/Application Scripts/net.nilambar.mitika",
    "~/Library/Containers/net.nilambar.mitika",
  ]
end
