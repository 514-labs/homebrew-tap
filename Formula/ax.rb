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
  version "0.5.1846-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1846-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "3631d9a3e5358d933a856827088709ccf292a3af1723b3ec755203e74b769e95"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1846-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "8cc3023129dcb19bf58979cf72123345d36e6ee82c62e515a00ceb1aabd5b282"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1846-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "4654ea146108687b88420d57cf9e02a96d21e1d4af589f0eb22ab2e8e8f525bc"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1846-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "15adb7dc9762efc3c8ca494a08668353191fbcbb75aedb6c091cb148c5f28bdb"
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
