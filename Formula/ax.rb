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
  version "0.5.2059-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2059-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "8a1d2929c0c7bb892b41d98b6596a10dcc1bc5d71449a60831a4e36e5fe3c82f"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2059-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "bd39d03550d28d16ea2637dbae07f31ab6ac6ffd5905465c2895c2f0ef29f029"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2059-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "fb3ebc22971f511f3914230d360ebf189a77457775a9cc29c53938f54e376d45"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2059-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "f20fed8c11958e0c8486043bbceaf1b4086170da8e027efc86a714c896ecc18c"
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
