# typed: strict
# frozen_string_literal: true

# Written by server/scripts/cli-formula.sh in the release of barberry 0.27.0; a release replaces it.
class Barberry < Formula
  desc "Catalog, tasting notes and exports of Barberry Garden, from the command-line"
  homepage "https://barberry.io"

  on_macos do
    on_arm do
      url "https://github.com/barberry-io/homebrew-tap/releases/download/barberry-v0.27.0/barberry-0.27.0-aarch64-apple-darwin.tar.gz"
      sha256 "0e140f1c6abc71956e84f214a3a9edc2cb0c8d99a85be0718b32d5e464796088"
    end
    on_intel do
      url "https://github.com/barberry-io/homebrew-tap/releases/download/barberry-v0.27.0/barberry-0.27.0-x86_64-apple-darwin.tar.gz"
      sha256 "ed8e1c2fa517d24706e24d97087b473a623c6507fb3a0aa89d0dbaee5d2e115d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/barberry-io/homebrew-tap/releases/download/barberry-v0.27.0/barberry-0.27.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7996585219683c51ad80aebf1db08c521e1d1b093f7a215edae748e472a3c415"
    end
    on_intel do
      url "https://github.com/barberry-io/homebrew-tap/releases/download/barberry-v0.27.0/barberry-0.27.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "11757909302fdda08dedcc1a776b418556786ac095e0d4175cdd318bdc1bd831"
    end
  end

  def install
    bin.install "barberry"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/barberry --version")
  end
end
