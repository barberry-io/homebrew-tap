# typed: strict
# frozen_string_literal: true

# Written by server/scripts/cli-formula.sh in the release of barberry 0.34.0; a release replaces it.
class Barberry < Formula
  desc "Catalog, tasting notes and exports of Barberry Garden, from the command-line"
  homepage "https://barberry.io"

  on_macos do
    on_arm do
      url "https://github.com/barberry-io/homebrew-tap/releases/download/barberry-v0.34.0/barberry-0.34.0-aarch64-apple-darwin.tar.gz"
      sha256 "58aa06daff9a0c2b5fa2a21a1e71e0a0ca63eb5d18a0f08e5f2c6dda6c6070c9"
    end
    on_intel do
      url "https://github.com/barberry-io/homebrew-tap/releases/download/barberry-v0.34.0/barberry-0.34.0-x86_64-apple-darwin.tar.gz"
      sha256 "3196dc07d5f92adc117144a60469fd43371c4503b1471a88b8d424ee06d7c53f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/barberry-io/homebrew-tap/releases/download/barberry-v0.34.0/barberry-0.34.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "58c308b4928401156efebe07a4a973794129fd16ec7afe978defe9c31ec26eb3"
    end
    on_intel do
      url "https://github.com/barberry-io/homebrew-tap/releases/download/barberry-v0.34.0/barberry-0.34.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "bf3ef071266d5db61be9b64ba04e2b792185afe569cb9c41b2da89fa2279cb04"
    end
  end

  def install
    bin.install "barberry"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/barberry --version")
  end
end
