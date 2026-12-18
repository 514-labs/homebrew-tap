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
  version "0.5.1931-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1931-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "3398854ae20e57fa45a2f3fcd2466ee6036804c92e55423713d7f369f0e53dfc"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1931-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "3c8a40541dac84e2ec740c2834b00e4fca50e47a5854696c08bad03bec9dd5d4"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1931-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "b9d392287aecdc924bbf69f7709ef0479020523680a9a3c3759844ee48033d48"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1931-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "15542f2c516e30e9c2ee219878c63e30ec3262821dc04de7dd1e6815d513dd44"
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
