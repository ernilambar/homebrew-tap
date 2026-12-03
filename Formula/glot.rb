# typed: false
# frozen_string_literal: true

class Glot < Formula
  desc "CLI tool for translating WordPress .po files using any OpenAI-compatible backend"
  homepage "https://github.com/ernilambar/glot-cli"
  url "https://github.com/ernilambar/glot-cli/releases/download/v2.0.0/glot-darwin-arm64"
  sha256 "693f0be254c94216a257c78a6b69131575fadac7b2efcf58a453db49910e7982"
  license "MIT"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install Dir["glot-darwin-*"].first => "glot"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/glot --version")
  end
end
