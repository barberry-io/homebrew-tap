# typed: strict
# frozen_string_literal: true

# Written by server/scripts/cli-formula.sh in the release of barberry 0.40.0; a release replaces it.
class Barberry < Formula
  desc "Catalog, tasting notes and exports of Barberry Garden, from the command-line"
  homepage "https://barberry.io"

  on_macos do
    on_arm do
      url "https://github.com/barberry-io/homebrew-tap/releases/download/barberry-v0.40.0/barberry-0.40.0-aarch64-apple-darwin.tar.gz"
      sha256 "bb0a43d69408ab9d918a01f6413e9456964142481663acaad668cd244d6ebbd4"
    end
    on_intel do
      url "https://github.com/barberry-io/homebrew-tap/releases/download/barberry-v0.40.0/barberry-0.40.0-x86_64-apple-darwin.tar.gz"
      sha256 "b420fb892f792c6b2f39419c6286e4d6e7ad55f176e84f9c24c384811c36156a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/barberry-io/homebrew-tap/releases/download/barberry-v0.40.0/barberry-0.40.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "793360c51bb62e508fa638af46175e894cf8ee5ad421cc3cd01221656c5ecf74"
    end
    on_intel do
      url "https://github.com/barberry-io/homebrew-tap/releases/download/barberry-v0.40.0/barberry-0.40.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ef1157c1ffc56e8ba9d7686c4800d8fc55315aae795d970f15997bdc9567e6ae"
    end
  end

  def install
    bin.install "barberry"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/barberry --version")
  end
end
