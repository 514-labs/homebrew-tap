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
  version "0.5.1863-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1863-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "93bc3d111651946eb9e67ec7a54adbf8a9d56987620198f2d79add1cea73c8ff"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1863-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "2d0ddfd2ab02e96a996dbb0fc3554c620dc7d770463e6f0b10f58c3ad9ec90e6"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1863-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "9a0082b9bb8233a34113b308d1b556dcbb58652d28a8742f63349f314b1681fd"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1863-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "fc59e3684e2b36fc94b2a932efe3f1867ebb311b8c1443bc2805bbe3612a34de"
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
