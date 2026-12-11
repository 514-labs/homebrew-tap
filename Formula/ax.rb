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
  version "0.5.1855-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1855-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "095bc98e7d8631b4e282835f854e99ad2b3f253ed89e5e1142a3f34b8e1c8c82"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1855-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "438acd5cf7f93efd072558d100954003341a5b0924efb7cdf484e2495086287a"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1855-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "4e298eb4d8a10a55bb8f6b12ae047356203ddab9722d6ae560f5f2a9bd921e8c"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1855-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "700b2dffd9d1b354f9cffb2cdbf6a141722299fbab056d854f0187f98ca5f2fd"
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
