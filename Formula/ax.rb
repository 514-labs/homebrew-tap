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
  version "0.5.1996-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1996-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "14ce7208f2cf4aefd387eb7d481b611bf90f9d2367b3c0ebe8fc4f6a8856a1a2"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1996-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "b84f49cff20d9e5e975a854bbb6ae11dfa368b8edb9fc529dcf3ea4639c5ec7f"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1996-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "691f908894ec3130bff106aaa5f8e44396d9d27722019b160404e5ed61728d10"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1996-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "992d3695f44ea61804f87f3a0fa208daf5870b1fcdb227549dec1c776d3e7181"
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
