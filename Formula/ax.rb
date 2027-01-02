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
  version "0.5.2090-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2090-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "901efc5fd965d66df537d29bee4a0da13de176560930ba2e397bfbefd9526879"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2090-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "e6dfc4925b10807d04ccb32fa5f5c42ed587684742612cd6cc66df789528fcbd"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2090-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "e823b57aabf9cbf6c952fefbe962239ba7063c12b9af8dfdb80e04824a877a42"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2090-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "f22aa4cb35fee549ad99aad7482ccbc8df82445edd1cb20c1cbd4a629677565d"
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
