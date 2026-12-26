# typed: false
# frozen_string_literal: true

# AUTO-GENERATED — do not edit by hand.
#
# Regenerated on every stable `axp` CLI release by the `publish-homebrew`
# job in 514-labs/axp's .github/workflows/release-cli.yml, via
# tooling/scripts/render-homebrew-formula.mjs. Hand edits are overwritten on
# the next release; change the generator instead.
#
# ENG-3612 deprecation window: `axp` is the old name for the `ax` CLI. This
# installs a byte-identical binary that prints a deprecation warning on every
# invocation; switch to `brew install 514-labs/tap/ax`.
class Axp < Formula
  desc "CLI for the 514 agent-experience platform"
  homepage "https://514.ax"
  version "0.5.2023-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2023-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "0d6976ad2d523981ee2787dcc1a7ac418d9ecc67d7609b1bd65117df087e0613"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2023-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "9994bdfdbb736a45b9dfbd76c93f3a5ac3627744e0230dbbfe0513797297ca5b"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2023-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "07afd43ae3207d8a420efb2d790652b1d5a0e9fd3f1f18ee8d547acee7236599"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2023-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "35ab273d4e8ec481d1aea4a711d4da643314d1f968b081fb661c8e5cbab30ca1"
    end
  end

  def install
    # brew fetched (and sha256-verified) the per-arch archive
    # (`axp.tar.gz`), whose only member is the `axp` executable.
    bin.install "axp"
  end

  def caveats
    <<~EOS
      Sign in:
          https://app.514.ax/sign-in
          ax auth login --token <token>
      Then get oriented:
          ax auth status

      Next: create your first experiment
          ax experiment create my-first-experiment --template cli-install   # see --help for the required flags

      Learn how to use ax: `ax learn`
      Already have experiments? `ax experiment list`
    EOS
  end

  test do
    # Keep the smoke test hermetic — `axp --version` otherwise pings the
    # update channel, which brew's test sandbox should not depend on.
    ENV["AXP_NO_UPDATE_CHECK"] = "1"
    assert_match version.to_s, shell_output("#{bin}/axp --version")
  end
end
