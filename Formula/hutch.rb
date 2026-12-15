# typed: false
# frozen_string_literal: true

class Hutch < Formula
  desc "Turn a GitHub pull request into a local review bundle and an agent-ready prompt"
  homepage "https://github.com/ernilambar/hutch"
  url "https://github.com/ernilambar/hutch/releases/download/v0.1.0/hutch-darwin-arm64"
  sha256 "8f2e117a57be5b1747091951510c76eded233bbc08baf2b042834e60297a03df"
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
