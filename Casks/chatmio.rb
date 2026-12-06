cask "chatmio" do
  version "0.1.3"
  sha256 "b350d1c6db32324baf97c4bf414314b899c1e08eb2d6f6968748a53713632840"

  url "https://github.com/ernilambar/chatmio/releases/download/v#{version}/Chatmio-macos-arm64.zip"
  name "Chatmio"
  desc "Desktop client for OpenAI-compatible chat APIs"
  homepage "https://github.com/ernilambar/chatmio"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on :macos

  app "Chatmio.app"

  # The app is ad-hoc signed, not notarized; drop the quarantine flag so
  # Gatekeeper does not block the first launch.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Chatmio.app"]
  end

  zap trash: "~/Library/Application Support/chatmio"
end
