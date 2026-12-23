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
  version "0.5.1984-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1984-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "241605a3aa8de0c182434b3f9a465031b24b861d72c77dfe9eb48bec4b305a10"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1984-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "257c10add8ec40d9085c0bf8a48efa3fac7f9f0fc0ffd8d07dca13961c511360"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1984-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "d09b7bbec85729124ff83329e74093b0f214fbe32c9e064d2842ad888e72e763"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1984-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "5e2da96ea06504495cd89903908fbb3cd62d926c2de2e639a10945b8a31396a2"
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
