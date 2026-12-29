# typed: false
# frozen_string_literal: true

class Hutch < Formula
  desc "Turn a GitHub pull request into a local review bundle and an agent-ready prompt"
  homepage "https://github.com/ernilambar/hutch"
  url "https://github.com/ernilambar/hutch/releases/download/v0.1.4/hutch-darwin-arm64"
  sha256 "7416ebf4272f90183bb3343041ce0999cc10d96c25c9563a6f59f873bc5a6098"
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
