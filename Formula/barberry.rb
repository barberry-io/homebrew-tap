# typed: strict
# frozen_string_literal: true

# Written by server/scripts/cli-formula.sh in the release of barberry 0.35.0; a release replaces it.
class Barberry < Formula
  desc "Catalog, tasting notes and exports of Barberry Garden, from the command-line"
  homepage "https://barberry.io"

  on_macos do
    on_arm do
      url "https://github.com/barberry-io/homebrew-tap/releases/download/barberry-v0.35.0/barberry-0.35.0-aarch64-apple-darwin.tar.gz"
      sha256 "eb9c560d9c146537eff85f184b8efbf41f00095832447fb6ad93a1353bc0de94"
    end
    on_intel do
      url "https://github.com/barberry-io/homebrew-tap/releases/download/barberry-v0.35.0/barberry-0.35.0-x86_64-apple-darwin.tar.gz"
      sha256 "6c2ae51882dd17e0020f7dbbc0ef0bd0a416b661fd42415512e141bfb305a475"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/barberry-io/homebrew-tap/releases/download/barberry-v0.35.0/barberry-0.35.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4aa9d74c786330e9075c44be5fee6199a96fb683300b61e1967a170d0b1d4007"
    end
    on_intel do
      url "https://github.com/barberry-io/homebrew-tap/releases/download/barberry-v0.35.0/barberry-0.35.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a710f7a51f3e84ce91aa80a4e509813c0498d9d3e9604cd46c00993817da5b45"
    end
  end

  def install
    bin.install "barberry"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/barberry --version")
  end
end
