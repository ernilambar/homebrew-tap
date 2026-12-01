cask "termiz" do
  version "0.1.1"
  sha256 "72b2833a69c59cf581fa3f5089b77403f8f63e022641f9bb8fcad29d8d17c1d1"

  url "https://github.com/ernilambar/termiz/releases/download/v#{version}/Termiz-macos-arm64.zip"
  name "Termiz"
  desc "Clean, configurable terminal"
  homepage "https://github.com/ernilambar/termiz"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Termiz.app"

  # The app is ad-hoc signed, not notarized; drop the quarantine flag so
  # Gatekeeper does not block the first launch.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Termiz.app"]
  end

  zap trash: [
    "~/.config/termiz",
    "~/.local/state/termiz",
    "~/Library/Logs/termiz.log",
  ]
end
