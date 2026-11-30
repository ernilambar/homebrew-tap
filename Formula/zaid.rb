# typed: false
# frozen_string_literal: true

class Zaid < Formula
  desc "AI-powered CLI toolkit"
  homepage "https://github.com/ernilambar/zaid"
  url "https://github.com/ernilambar/zaid/releases/download/v3.0.2/zaid-darwin-arm64"
  sha256 "d8ced681f80f1e5809deac68100f1c89caee71422e845d051fdc0efd1b02cfcd"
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
