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
  version "0.5.2018-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2018-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "65db337e6b045b92911329c372794e0190374f109078cde5e5da73063911aaad"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2018-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "2d030d2972333eeb798b033c51fe0c68ebf8979d7343525114f7868dfbf2ff0a"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2018-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "cf69869d24565ca604d3bf8f7bea1e1247c8e1cc4dc701b44c7de19ff46ff1b2"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2018-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "c5cc341e6a45cb1fbc953d8b554035096e41ef0620963a3f12e0fc77f89f9c63"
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
