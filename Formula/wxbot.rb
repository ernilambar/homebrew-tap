# typed: false
# frozen_string_literal: true

class Wxbot < Formula
  desc "AI weather assistant in your terminal"
  homepage "https://github.com/ernilambar/wxbot"
  url "https://github.com/ernilambar/wxbot/releases/download/v0.3.4/wxbot-darwin-arm64"
  sha256 "0260b2bad33b973a103ed3df40fafab30f44052efb3463e905896434570d0120"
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
