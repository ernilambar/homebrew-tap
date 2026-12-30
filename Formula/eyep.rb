# typed: false
# frozen_string_literal: true

class Eyep < Formula
  desc "Inspect geographical and network details for an IP address or local machine"
  homepage "https://github.com/ernilambar/eyep"
  url "https://github.com/ernilambar/eyep/releases/download/v1.3.0/eyep-darwin-arm64"
  sha256 "9b0f604f81745a20ba6ee7f25fd5ac355460a0bd293b27cd68a8a43aadd083b1"
  license "MIT"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install Dir["eyep-darwin-*"].first => "eyep"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/eyep --version")
  end
end
