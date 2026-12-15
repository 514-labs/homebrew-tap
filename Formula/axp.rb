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
  version "0.5.1883-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1883-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "9481030d2b6d20f2436d970af88d35200e41c51b6150b0b275852209d60bf1bd"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1883-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "2d8153674b1a961534fcf552caf128c251d9c4d8841fbdcf5d7fa0213fe7f178"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1883-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "70d956e265e8ceee17a5d60beca505fb86dd66cbca7db0beb7f808de8f8a22c8"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1883-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "73ecda62f8682d14811abe03483bccf9a496d2f3456d6aac85f726dd3e04c73e"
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
