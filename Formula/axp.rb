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
  version "0.5.2084-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2084-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "36cc5f88143b7170f5b3b320e27c8ca55e823dfd9db158fedd095a5539a8df77"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2084-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "ccaf5e0310461dfafe8957b388abf9410f22f38e38817484114c17491a3d5764"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2084-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "6fb34093985c21fa768fc8ec168597e505c50897d03d1279cd424f7b5aa5ed5b"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2084-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "6a00332d571a128f23f2bdf02f73ce33e0e9736c76c75b6ed360131ee49fcdd5"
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
