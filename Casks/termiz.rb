cask "termiz" do
  version "0.1.4"
  sha256 "c7a1a00fbc752d605dd4f47fac55561c862c22b06c14246db8e7a44005a5bc9f"

  url "https://github.com/ernilambar/termiz/releases/download/v#{version}/Termiz-macos-arm64.zip"
  name "Termiz"
  desc "Minimal, GPU-accelerated terminal emulator"
  homepage "https://github.com/ernilambar/termiz"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on :macos

  app "Termiz.app"

  # The app is ad-hoc signed, not notarized; drop the quarantine flag so
  # Gatekeeper does not block the first launch.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Termiz.app"]
  end

  zap trash: "~/Library/Application Support/net.nilambar.termiz"
end
