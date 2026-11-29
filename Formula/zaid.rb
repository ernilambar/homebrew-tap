# typed: false
# frozen_string_literal: true

class Zaid < Formula
  desc "AI-powered CLI toolkit"
  homepage "https://github.com/ernilambar/zaid"
  url "https://github.com/ernilambar/zaid/releases/download/v3.0.1/zaid-darwin-arm64"
  sha256 "c12523b3bb872490c77266c237c7ad20af5a4c18024fb24525ec55cb92062c6a"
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
