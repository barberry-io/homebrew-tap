# typed: strict
# frozen_string_literal: true

# Written by server/scripts/cli-formula.sh in the release of barberry 0.37.0; a release replaces it.
class Barberry < Formula
  desc "Catalog, tasting notes and exports of Barberry Garden, from the command-line"
  homepage "https://barberry.io"

  on_macos do
    on_arm do
      url "https://github.com/barberry-io/homebrew-tap/releases/download/barberry-v0.37.0/barberry-0.37.0-aarch64-apple-darwin.tar.gz"
      sha256 "2265864db14a6efaf0483e95e4d0dcc96d5b470996660a3f63f2b8542c2e526a"
    end
    on_intel do
      url "https://github.com/barberry-io/homebrew-tap/releases/download/barberry-v0.37.0/barberry-0.37.0-x86_64-apple-darwin.tar.gz"
      sha256 "0d3f58e238968d44eabcbfa233db6ac965c09d03adc14f65efe6b1adf9210ef6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/barberry-io/homebrew-tap/releases/download/barberry-v0.37.0/barberry-0.37.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b68e63506d6e552e06efdc4ef68f2dc7c29763851be49682d8fabb73da9fb557"
    end
    on_intel do
      url "https://github.com/barberry-io/homebrew-tap/releases/download/barberry-v0.37.0/barberry-0.37.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e693e4419c4a02c81f58cac86852108b82a9b1306e6db036ac3a7b9d5909ba16"
    end
  end

  def install
    bin.install "barberry"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/barberry --version")
  end
end
