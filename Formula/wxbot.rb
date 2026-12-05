# typed: false
# frozen_string_literal: true

class Wxbot < Formula
  desc "AI weather assistant in your terminal"
  homepage "https://github.com/ernilambar/wxbot"
  url "https://github.com/ernilambar/wxbot/releases/download/v0.3.1/wxbot-darwin-arm64"
  sha256 "0c0c662dc93b791f5528a663c63d80738c90c767e5c82b713e19ec7b46dc04a1"
  license "MIT"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install Dir["wxbot-darwin-*"].first => "wxbot"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/wxbot --version")
  end
end
