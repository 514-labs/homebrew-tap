# typed: false
# frozen_string_literal: true

# AUTO-GENERATED — do not edit by hand.
#
# Regenerated on every stable `ax` CLI release by the `publish-homebrew`
# job in 514-labs/axp's .github/workflows/release-cli.yml, via
# tooling/scripts/render-homebrew-formula.mjs. Hand edits are overwritten on
# the next release; change the generator instead.
class Ax < Formula
  desc "CLI for the 514 agent-experience platform"
  homepage "https://514.ax"
  version "0.5.2054-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2054-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "d3ed70908e4754c5c3f1f2f0ed5e800a21ebf82faa5a3b9912e2b4f432060397"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2054-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "b5eaeff0d6c01ebfb3f81d1b1a29154872c907cc0597597458742a04cbebf155"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2054-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "5ebec20e93785c19a1a7021c22a4b48a5857b4eaddd20d2e42112431562ad2c5"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2054-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "ff6640948ef7f0de510a4f5a29096cf04fad31832e9e0b78d9b1b77627d33d6d"
    end
  end

  def install
    # brew fetched (and sha256-verified) the per-arch archive
    # (`ax.tar.gz`), whose only member is the `ax` executable.
    bin.install "ax"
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
    # Keep the smoke test hermetic — `ax --version` otherwise pings the
    # update channel, which brew's test sandbox should not depend on.
    ENV["AXP_NO_UPDATE_CHECK"] = "1"
    assert_match version.to_s, shell_output("#{bin}/ax --version")
  end
end
