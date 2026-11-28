# typed: false
# frozen_string_literal: true

class Zaid < Formula
  desc "AI-powered CLI toolkit"
  homepage "https://github.com/ernilambar/zaid"
  url "https://github.com/ernilambar/zaid/releases/download/v3.0.0/zaid-darwin-arm64"
  sha256 "047d2f09483dc58c854d1aae6e78539ede045e54e5c443e413513a6220be6604"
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
