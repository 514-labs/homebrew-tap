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
  version "0.5.2048-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2048-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "ff9fb3c746e998ab204842c3e3afdd715cd97a93a4312e836eff4fe180bab1ba"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2048-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "4a367c38a63d73f2a36a5af2d192e815fef9f7c7f7628963fdd3318d34f15322"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2048-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "6f868da81618da00a5342b78edc4a1f1c664c9d522b09e6becf91d52633158f1"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2048-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "0379ecf54275d1b39e512f476db95b3691d1f48ef4950a185efe6f61d7f30e40"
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
