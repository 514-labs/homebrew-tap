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
  version "0.5.1982-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1982-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "e65a93b8be9ad986addbe38609d0db8ac97b91edfcb7b61b5548a96217e06230"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1982-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "d5357c20779bc9d51ba4e34ac005696db7d722289a2ee09a6bd21f287c37f90b"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1982-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "9a456e5a484d6676e71b6d96aa36851da7cbf84c82b23f6b9ee4d660f76e6f84"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1982-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "f661c8f3937070cbed003d33be3e651b39abd0dcbdec5d8e3e573711775c8866"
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
