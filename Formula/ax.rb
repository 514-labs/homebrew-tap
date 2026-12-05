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
  version "0.5.1834-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1834-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "5914df4607426197509dced07c6ab00e3c4226952b2a6557fe72f30848c5b1f3"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1834-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "65a5a1f73c9f17e403a928c61408c4c40fe94f71713a02a3a74551657aadc980"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1834-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "72f77c3bd76cdadca45d193be996de45f6f5049cd7b3426fae2d7b875fd1be0d"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1834-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "8440e33d3b60f5b0c60cb8afea4a94a910acad749bd94aa6a309e8d090eb78a5"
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
