# typed: false
# frozen_string_literal: true

class Wxbot < Formula
  desc "AI weather assistant in your terminal"
  homepage "https://github.com/ernilambar/wxbot"
  url "https://github.com/ernilambar/wxbot/releases/download/v0.3.1/wxbot-darwin-arm64"
  sha256 "2d38bdff719bba485f45eba099e84d43336d12ab9b0854c523292a5522ffa7e1"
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
