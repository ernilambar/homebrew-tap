# typed: false
# frozen_string_literal: true

class Epfix < Formula
  desc "Fix episode names in place"
  homepage "https://github.com/ernilambar/epfix"
  url "https://github.com/ernilambar/epfix/releases/download/v0.1.4/epfix-darwin-arm64"
  sha256 "49b266fe64c6ed40aa54642d6bbad0e919f7ce1f6b2fe0479f815e75cfd25381"
  license "MIT"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install Dir["epfix-darwin-*"].first => "epfix"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/epfix --version")
  end
end
