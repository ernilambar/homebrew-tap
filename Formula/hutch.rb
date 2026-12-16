# typed: false
# frozen_string_literal: true

class Hutch < Formula
  desc "Turn a GitHub pull request into a local review bundle and an agent-ready prompt"
  homepage "https://github.com/ernilambar/hutch"
  url "https://github.com/ernilambar/hutch/releases/download/v0.1.2/hutch-darwin-arm64"
  sha256 "4e0bea22a93ea364b2cb7e974d61d9198741873099ef3831fb3279d957763b7c"
  license "MIT"

  depends_on arch: :arm64
  depends_on macos: :sequoia

  def install
    bin.install Dir["hutch-darwin-*"].first => "hutch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/hutch --version")
  end
end
