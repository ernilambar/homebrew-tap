# typed: false
# frozen_string_literal: true

class Zaid < Formula
  desc "AI-powered CLI toolkit"
  homepage "https://github.com/ernilambar/zaid"
  url "https://github.com/ernilambar/zaid/releases/download/v3.0.3/zaid-darwin-arm64"
  sha256 "239d8701a5b20eeaac09e6b6807cc9b062a8d8aeb20a47535f6f832e9959f625"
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
