# typed: false
# frozen_string_literal: true

class Skycast < Formula
  desc "Terminal weather app"
  homepage "https://github.com/ernilambar/skycast"
  url "https://github.com/ernilambar/skycast/releases/download/v1.1.0/skycast-darwin-arm64"
  sha256 "3e9595b3959371e77036700cd5640902160796db02037f34335cf20ac3ac1194"
  license "MIT"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install Dir["skycast-darwin-*"].first => "skycast"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/skycast --version")
  end
end
