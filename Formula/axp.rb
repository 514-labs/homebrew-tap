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
  version "0.5.1921-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1921-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "784333f55a559bd344749fc99c05b1f2a2c67914f7f09c90f7839153fc4a61ee"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1921-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "f493da08ea89ecc77496cc6377b2718709e759a5c57499e3d4caee00f2a82e00"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1921-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "42ee2546a0d309dfc760fa34775600a665d11dc8cb7c401d283e77fc4aed5614"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1921-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "87dd91254631cee165f30d305cc4c5fe7d32392c00b31d7bcbcfd934ef3a06c8"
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
