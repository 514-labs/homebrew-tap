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
  version "0.5.1996-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1996-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "6ec226b3559e728eaf6da335c7267daa1f5a911fcf2d625f8d7fc4767e5f0bff"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1996-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "01346eb7b2506bbbfe91465b83db499fe6f1324cf5968759571e4dd75b6c5225"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1996-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "fa55058e2134ac8a4a3e7b4b3710094d064e4480e1ff5356893ea2d388849e5e"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1996-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "ce1c9f22006bacc4f62336ca161425cf917b06bef76420b7803d29aa35a7a928"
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
