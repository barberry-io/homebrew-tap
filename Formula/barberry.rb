# typed: strict
# frozen_string_literal: true

# Written by server/scripts/cli-formula.sh in the release of barberry 0.30.0; a release replaces it.
class Barberry < Formula
  desc "Catalog, tasting notes and exports of Barberry Garden, from the command-line"
  homepage "https://barberry.io"

  on_macos do
    on_arm do
      url "https://github.com/barberry-io/homebrew-tap/releases/download/barberry-v0.30.0/barberry-0.30.0-aarch64-apple-darwin.tar.gz"
      sha256 "3d9155d30d1be754e3d513c9b746dd4345ab9e21cb116b8a8d17100d1ca7906a"
    end
    on_intel do
      url "https://github.com/barberry-io/homebrew-tap/releases/download/barberry-v0.30.0/barberry-0.30.0-x86_64-apple-darwin.tar.gz"
      sha256 "4f345492a2f30be218dcc9e5ac1b23cfdac031e4af63260da1700d68e08ed1c5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/barberry-io/homebrew-tap/releases/download/barberry-v0.30.0/barberry-0.30.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b3fb423fc474c89c619d5c067466b18074750b97b030fcd9063214d1625b7723"
    end
    on_intel do
      url "https://github.com/barberry-io/homebrew-tap/releases/download/barberry-v0.30.0/barberry-0.30.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "28e44b9fe16e98261a96ef0d16a8d603ad8301628f6a17a1379ddfe6c8db97c6"
    end
  end

  def install
    bin.install "barberry"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/barberry --version")
  end
end
