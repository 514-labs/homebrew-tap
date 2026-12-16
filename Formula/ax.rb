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
  version "0.5.1908-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1908-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "5a1b6be9ed677d3ba2f65b456ee294e00f385f8bcbc999ebf302da365f61c5b4"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1908-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "55ab2b52bcf38872be33c7a77bd8c67bb89ef420a89a318567d673a11cc843e9"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1908-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "33c0d9dc28aa3c476070e26810027bd3e7552bb2fd28c5aae91d6bd12e90ad50"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1908-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "c8cf387f737de4921ac83f167ff58dc4b3653127a7ed46a04a3d5d1ae0864771"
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
