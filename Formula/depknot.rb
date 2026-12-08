# typed: false
# frozen_string_literal: true

class Depknot < Formula
  desc "Dependency update advisor for Composer, npm, and pnpm"
  homepage "https://github.com/ernilambar/depknot"
  url "https://github.com/ernilambar/depknot/releases/download/v0.1.1/depknot-darwin-arm64"
  sha256 "a48afe750fcb96bdccf268a70ea33beab6f091db104f89a23f8451f90dc1f0c6"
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
