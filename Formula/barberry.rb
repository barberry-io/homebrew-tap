# typed: strict
# frozen_string_literal: true

# Written by server/scripts/cli-formula.sh in the release of barberry 0.31.0; a release replaces it.
class Barberry < Formula
  desc "Catalog, tasting notes and exports of Barberry Garden, from the command-line"
  homepage "https://barberry.io"

  on_macos do
    on_arm do
      url "https://github.com/barberry-io/homebrew-tap/releases/download/barberry-v0.31.0/barberry-0.31.0-aarch64-apple-darwin.tar.gz"
      sha256 "87a9b9dd8177bae25974bca931614562699db0d589f1d26acac0c70c10361c9b"
    end
    on_intel do
      url "https://github.com/barberry-io/homebrew-tap/releases/download/barberry-v0.31.0/barberry-0.31.0-x86_64-apple-darwin.tar.gz"
      sha256 "3f0cfa228a6d4c09248d61306c7f0b6b32f13f104509a3da80e9b4f345e7c0f6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/barberry-io/homebrew-tap/releases/download/barberry-v0.31.0/barberry-0.31.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "95a097203a9dc5f93357850b99c09224b000dd84675cc43a8434bb0d7722ed1d"
    end
    on_intel do
      url "https://github.com/barberry-io/homebrew-tap/releases/download/barberry-v0.31.0/barberry-0.31.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "bb4aa3fb86fe8fbb33b655c1eee13eb9d6c58534f53deeeded795894b0e082e5"
    end
  end

  def install
    bin.install "barberry"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/barberry --version")
  end
end
