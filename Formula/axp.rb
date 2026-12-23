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
  version "0.5.1986-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1986-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "e6ad70247390d58be8be833d30537ab4283e948aefda55fe57b165250e0aa2a3"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1986-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "b490d1eb3f593b7fa8e36e3efcd38fa0c24eaef32e0177d64ff44ecfa354b245"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1986-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "a9127b67284eee9cd561f50f1f23bf723c66f1f47c0202079504bf5bccaecdf1"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1986-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "8813a538982393a5185c20f48532eac4b92ec9b65cbaa260cc698ff90f2b254e"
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
