# typed: false
# frozen_string_literal: true

class Hutch < Formula
  desc "Turn a GitHub pull request into a local review bundle and an agent-ready prompt"
  homepage "https://github.com/ernilambar/hutch"
  url "https://github.com/ernilambar/hutch/releases/download/v0.1.3/hutch-darwin-arm64"
  sha256 "ed71d77dcae292f8c8ce9941e15dd3f98858609fddd832a125e3ee61e37dfb6c"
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
