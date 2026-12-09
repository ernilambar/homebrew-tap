# typed: false
# frozen_string_literal: true

class Zaid < Formula
  desc "AI-powered CLI toolkit"
  homepage "https://github.com/ernilambar/zaid"
  url "https://github.com/ernilambar/zaid/releases/download/v3.0.4/zaid-darwin-arm64"
  sha256 "5d230fb29d514c791ed30cecb2c29cb9011df7fe97c03a4630fb6db2995122c7"
  license "MIT"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install Dir["zaid-darwin-*"].first => "zaid"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/zaid --version")
  end
end
