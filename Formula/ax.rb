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
  version "0.5.1951-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1951-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "a6b9fbc4da6bc959a3303fa455335f0a765b908a0366971dc47e68fde0cec3f1"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1951-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "fdf7cece75005a0eeb2defef9ebec8784eeef5e0c36be28e930586ef4e364c8c"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1951-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "cce043cce1ec69a2a429d2770f3163d64769256ee8f88014fef0c265c05bdaa3"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1951-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "df568919c9c9d3a610571389447d2df0b8da084a118a8e76cf39b8c771c92b06"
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
