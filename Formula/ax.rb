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
  version "0.5.1856-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1856-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "26d337de26362d3c021015b4c5a5fde3425b3b7b99ad1bb8e70e2d5230e9ca8e"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1856-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "e69449c9f39df32827c411ee5410695c8a06b9a61ef93cb092841f66ad80d2c9"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1856-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "315f9d21333c7423a9705097fb622260df182b49b413b7d6055d5dafb07a0a56"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1856-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "2add55ab8adc22e472d1449ed3807f8359165db4bbc906346371db5b5db85e44"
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
