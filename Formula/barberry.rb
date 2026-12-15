# typed: strict
# frozen_string_literal: true

# Written by server/scripts/cli-formula.sh in the release of barberry 0.32.0; a release replaces it.
class Barberry < Formula
  desc "Catalog, tasting notes and exports of Barberry Garden, from the command-line"
  homepage "https://barberry.io"

  on_macos do
    on_arm do
      url "https://github.com/barberry-io/homebrew-tap/releases/download/barberry-v0.32.0/barberry-0.32.0-aarch64-apple-darwin.tar.gz"
      sha256 "fd5cc3967e4cf624dfbc6b4c2aee6ba30c1ead9f48857667139eed09d5c5bfe4"
    end
    on_intel do
      url "https://github.com/barberry-io/homebrew-tap/releases/download/barberry-v0.32.0/barberry-0.32.0-x86_64-apple-darwin.tar.gz"
      sha256 "9363c33327ef47771a8cd7ecdfffe5115be16b01edcdffe2dbfb1055b19129a9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/barberry-io/homebrew-tap/releases/download/barberry-v0.32.0/barberry-0.32.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "28c9f9982de94bac51f226160c456d2bb67b73e539b9daf8f1b6fc1ff4d5af59"
    end
    on_intel do
      url "https://github.com/barberry-io/homebrew-tap/releases/download/barberry-v0.32.0/barberry-0.32.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3bd44d3823e3e73a6f1722d73caef33c72e514b1ce2e248559698ad50a610903"
    end
  end

  def install
    bin.install "barberry"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/barberry --version")
  end
end
