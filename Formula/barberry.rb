# typed: strict
# frozen_string_literal: true

# Written by server/scripts/cli-formula.sh in the release of barberry 0.38.0; a release replaces it.
class Barberry < Formula
  desc "Catalog, tasting notes and exports of Barberry Garden, from the command-line"
  homepage "https://barberry.io"

  on_macos do
    on_arm do
      url "https://github.com/barberry-io/homebrew-tap/releases/download/barberry-v0.38.0/barberry-0.38.0-aarch64-apple-darwin.tar.gz"
      sha256 "87d75caf5204cc9eaba1374aa4f3b371f74165a33a7295ed17dd29c62e730882"
    end
    on_intel do
      url "https://github.com/barberry-io/homebrew-tap/releases/download/barberry-v0.38.0/barberry-0.38.0-x86_64-apple-darwin.tar.gz"
      sha256 "c26b42017f307525f576a64654c729a6b633ce1d0228083fbbf12fd266ad483d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/barberry-io/homebrew-tap/releases/download/barberry-v0.38.0/barberry-0.38.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6fd62f543bca2ec8d6fbdd65c2e98ee4168697a7371d78ac423fdadb19d9ba01"
    end
    on_intel do
      url "https://github.com/barberry-io/homebrew-tap/releases/download/barberry-v0.38.0/barberry-0.38.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1d21e1c880cbb8870644b09b5d59c51cbae763640e6f4a24b140cd5423cc7e2e"
    end
  end

  def install
    bin.install "barberry"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/barberry --version")
  end
end
