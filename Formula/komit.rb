# typed: false
# frozen_string_literal: true

class Komit < Formula
  desc "AI commit messages from your staged diff"
  homepage "https://github.com/ernilambar/komit"
  url "https://github.com/ernilambar/komit/releases/download/v0.1.7/komit-v0.1.7-darwin-arm64.tar.gz"
  sha256 "7f3e7d5bc626a74e1f8b248da3b1fe234d26bd62260625a11625073a25a1d3ca"
  license "MIT"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "komit"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/komit --version")
  end
end
