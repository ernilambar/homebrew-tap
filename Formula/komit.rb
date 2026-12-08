# typed: false
# frozen_string_literal: true

class Komit < Formula
  desc "AI commit messages from your staged diff"
  homepage "https://github.com/ernilambar/komit"
  url "https://github.com/ernilambar/komit/releases/download/v0.1.10/komit-v0.1.10-darwin-arm64.tar.gz"
  sha256 "e3e4efe5a629a339e7ca699231df17d8cad80d76b29e4122b731ac3dcdade37b"
  license "MIT"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "komit"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/komit --version")
  end
end
