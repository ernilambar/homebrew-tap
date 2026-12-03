# typed: false
# frozen_string_literal: true

class Glot < Formula
  desc "CLI tool for translating WordPress .po files using any OpenAI-compatible backend"
  homepage "https://github.com/ernilambar/glot-cli"
  url "https://github.com/ernilambar/glot-cli/releases/download/v1.0.13/glot-darwin-arm64"
  sha256 "7c3e5a93641fbdb345c6e3cd480692a48a76a6ec22ed56e250bf36e1a1779698"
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
