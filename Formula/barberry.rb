# typed: strict
# frozen_string_literal: true

# Written by server/scripts/cli-formula.sh in the release of barberry 0.39.0; a release replaces it.
class Barberry < Formula
  desc "Catalog, tasting notes and exports of Barberry Garden, from the command-line"
  homepage "https://barberry.io"

  on_macos do
    on_arm do
      url "https://github.com/barberry-io/homebrew-tap/releases/download/barberry-v0.39.0/barberry-0.39.0-aarch64-apple-darwin.tar.gz"
      sha256 "0c26c04868d0637254e5efa4d773a86e4519b500270dab84a357897097b95f37"
    end
    on_intel do
      url "https://github.com/barberry-io/homebrew-tap/releases/download/barberry-v0.39.0/barberry-0.39.0-x86_64-apple-darwin.tar.gz"
      sha256 "6d5a67de7f644536b8053234ee20ee0ba00b3cf7473f76708b8269fd2f4206af"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/barberry-io/homebrew-tap/releases/download/barberry-v0.39.0/barberry-0.39.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d34a5d5b2875511c3e7a08c00445324914051593db34f07fbdeb6c8793410b74"
    end
    on_intel do
      url "https://github.com/barberry-io/homebrew-tap/releases/download/barberry-v0.39.0/barberry-0.39.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "bfd919f73774e46342ce1d9064c38a9f96a714bbccd53bb29d2ddd58c74a3ba4"
    end
  end

  def install
    bin.install "barberry"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/barberry --version")
  end
end
