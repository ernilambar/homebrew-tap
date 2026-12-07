# typed: false
# frozen_string_literal: true

class Wxbot < Formula
  desc "AI weather assistant in your terminal"
  homepage "https://github.com/ernilambar/wxbot"
  url "https://github.com/ernilambar/wxbot/releases/download/v0.3.2/wxbot-darwin-arm64"
  sha256 "8859c1e87ff06be1b3f77060b082cb5809b89ab78935c2f968af09c8bd2811bd"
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
