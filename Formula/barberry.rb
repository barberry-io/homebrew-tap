# typed: strict
# frozen_string_literal: true

# Written by server/scripts/cli-formula.sh in the release of barberry 0.33.0; a release replaces it.
class Barberry < Formula
  desc "Catalog, tasting notes and exports of Barberry Garden, from the command-line"
  homepage "https://barberry.io"

  on_macos do
    on_arm do
      url "https://github.com/barberry-io/homebrew-tap/releases/download/barberry-v0.33.0/barberry-0.33.0-aarch64-apple-darwin.tar.gz"
      sha256 "8ea1a802e4500c6e788f0c35cdef031fcf8120d8aeeedbe07f22e0bc28cc51be"
    end
    on_intel do
      url "https://github.com/barberry-io/homebrew-tap/releases/download/barberry-v0.33.0/barberry-0.33.0-x86_64-apple-darwin.tar.gz"
      sha256 "1bc67d1abbe0848efb91634b369a905403b4c1472b470b01a7b96692c939fd88"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/barberry-io/homebrew-tap/releases/download/barberry-v0.33.0/barberry-0.33.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "23c75534894e2274b33637bca4d12b3bace765752b3257b187f63cb0bfb1949b"
    end
    on_intel do
      url "https://github.com/barberry-io/homebrew-tap/releases/download/barberry-v0.33.0/barberry-0.33.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "813fb006ae51196643b363f24b8db073ebf4b4397e64fbc3d14def7f0ee6532b"
    end
  end

  def install
    bin.install "barberry"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/barberry --version")
  end
end
