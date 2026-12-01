cask "termiz" do
  version "0.1.2"
  sha256 "69f559d2cf084373b0b7f0815a9a633449f5582e5d13ee51e3c3f0906a80f5fe"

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
