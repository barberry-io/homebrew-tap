# typed: strict
# frozen_string_literal: true

# Written by server/scripts/cli-formula.sh in the release of barberry 0.36.0; a release replaces it.
class Barberry < Formula
  desc "Catalog, tasting notes and exports of Barberry Garden, from the command-line"
  homepage "https://barberry.io"

  on_macos do
    on_arm do
      url "https://github.com/barberry-io/homebrew-tap/releases/download/barberry-v0.36.0/barberry-0.36.0-aarch64-apple-darwin.tar.gz"
      sha256 "6cddc9c1a3f56d3d3ce70c0c0c687ba2f4c7ddab1ed8f2c194cb759f96c57943"
    end
    on_intel do
      url "https://github.com/barberry-io/homebrew-tap/releases/download/barberry-v0.36.0/barberry-0.36.0-x86_64-apple-darwin.tar.gz"
      sha256 "c155a9616a5147039eac44c86618e4a49c4cfa2998dd80a7c62caef547003daf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/barberry-io/homebrew-tap/releases/download/barberry-v0.36.0/barberry-0.36.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6a76af6ac53fcf59a4ee84a96888c9fb27bb01ba8f4da907605174cc450bc446"
    end
    on_intel do
      url "https://github.com/barberry-io/homebrew-tap/releases/download/barberry-v0.36.0/barberry-0.36.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "872c035e9243c5cadab8984a30223f3f26d6046770c7349b8de3c9b1c85f0650"
    end
  end

  def install
    bin.install "barberry"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/barberry --version")
  end
end
