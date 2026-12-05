# typed: false
# frozen_string_literal: true

class Wxbot < Formula
  desc "AI weather assistant in your terminal"
  homepage "https://github.com/ernilambar/wxbot"
  url "https://github.com/ernilambar/wxbot/releases/download/v0.3.1/wxbot-darwin-arm64"
  sha256 "8889ed63f04c4f6576ec75da0c67347b6b6cecbaca637b4da3847aa8a8e3da0f"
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
