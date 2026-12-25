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
  version "0.5.2011-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2011-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "81f2ed3bf66dac9560f14a30e55a6adcefde077999485cc6093b5856f69703f2"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2011-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "e9fbdac8b34df43e476249fed866fd2c4f4d1bc7cd73cfb106dfb41c5385b36b"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2011-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "948861fde121452736ee137e10312d2c532b6d90c9d6642906b5d25cdebaa611"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2011-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "463ad48a74dc6030fe80bcc9a96ecacffcfcbdcf20a16eac600a4bf10d5de587"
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
