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
  version "0.5.1841-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1841-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "96427bea4906729106c0a53c3c60c1a354d1b3b6e449f5595731fad7e45d2c20"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1841-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "282d5cdd555ef7fcae0d75d0c0938eb1a55a48a2044fbc9d5f755a4f1547929b"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1841-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "ce72a678a04dcf17c0f5ae23a835656d3b91f6544ddfc13b1a395ea166c9a5aa"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1841-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "c6be49746b1c46e2dfc0dea55c145fc66177f53ba9c5c14a6d7a8df8843d4dcf"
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
