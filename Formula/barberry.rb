# typed: strict
# frozen_string_literal: true

# Written by server/scripts/cli-formula.sh in the release of barberry 0.30.1; a release replaces it.
class Barberry < Formula
  desc "Catalog, tasting notes and exports of Barberry Garden, from the command-line"
  homepage "https://barberry.io"

  on_macos do
    on_arm do
      url "https://github.com/barberry-io/homebrew-tap/releases/download/barberry-v0.30.1/barberry-0.30.1-aarch64-apple-darwin.tar.gz"
      sha256 "bea844627ab3ee0b8781297c085fe3c78f287e059c5eabc7a136abd51c7035eb"
    end
    on_intel do
      url "https://github.com/barberry-io/homebrew-tap/releases/download/barberry-v0.30.1/barberry-0.30.1-x86_64-apple-darwin.tar.gz"
      sha256 "444094ad1fc38605370422ef52456a3bb652891407c3a682ede7f13fe3379d5c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/barberry-io/homebrew-tap/releases/download/barberry-v0.30.1/barberry-0.30.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d965cca341600f86d0c3b91fcde02ee0736fbf52f171e6a341451795512f0a1d"
    end
    on_intel do
      url "https://github.com/barberry-io/homebrew-tap/releases/download/barberry-v0.30.1/barberry-0.30.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "85f4fdcf4aa430e8dee7beb99166e98e4d951832b542e0789ad3ccf26eb91bd1"
    end
  end

  def install
    bin.install "barberry"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/barberry --version")
  end
end
