# typed: false
# frozen_string_literal: true

class Depknot < Formula
  desc "Dependency update advisor for Composer, npm, and pnpm"
  homepage "https://github.com/ernilambar/depknot"
  url "https://github.com/ernilambar/depknot/releases/download/v0.1.0/depknot-darwin-arm64"
  sha256 "8ec3310c3959eb3cc645eaf3d445773a1f7a4aaa3ebd5454e461b7a35ed38177"
  license "MIT"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install Dir["depknot-darwin-*"].first => "depknot"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/depknot --version")
  end
end
