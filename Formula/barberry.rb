# typed: strict
# frozen_string_literal: true

# Written by server/scripts/cli-formula.sh in the release of barberry 0.29.0; a release replaces it.
class Barberry < Formula
  desc "Catalog, tasting notes and exports of Barberry Garden, from the command-line"
  homepage "https://barberry.io"

  on_macos do
    on_arm do
      url "https://github.com/barberry-io/homebrew-tap/releases/download/barberry-v0.29.0/barberry-0.29.0-aarch64-apple-darwin.tar.gz"
      sha256 "17a5c17733de14241458b8d814d22ba49fbdfaa0a930ac3e81eadef2461bc2d2"
    end
    on_intel do
      url "https://github.com/barberry-io/homebrew-tap/releases/download/barberry-v0.29.0/barberry-0.29.0-x86_64-apple-darwin.tar.gz"
      sha256 "a915b0696d68514d9959d84e9eb683fc74b045ed90caa8092489ee6013652570"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/barberry-io/homebrew-tap/releases/download/barberry-v0.29.0/barberry-0.29.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c71cdc2d83884a20eda09f2111a19b67b7cd5cbe5b9e3ea276ab1a8a3725c4a6"
    end
    on_intel do
      url "https://github.com/barberry-io/homebrew-tap/releases/download/barberry-v0.29.0/barberry-0.29.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1a342ace63bb8debad00c0a74ca9634bf4a7e7459a136d9f88eef6b25c9356f8"
    end
  end

  def install
    bin.install "barberry"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/barberry --version")
  end
end
