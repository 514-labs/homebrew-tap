# typed: false
# frozen_string_literal: true

# AUTO-GENERATED — do not edit by hand.
#
# Regenerated on every stable `axp` CLI release by the `publish-homebrew`
# job in 514-labs/axp's .github/workflows/release-cli.yml, via
# tooling/scripts/render-homebrew-formula.mjs. Hand edits are overwritten on
# the next release; change the generator instead.
#
# ENG-3612 deprecation window: `axp` is the old name for the `ax` CLI. This
# installs a byte-identical binary that prints a deprecation warning on every
# invocation; switch to `brew install 514-labs/tap/ax`.
class Axp < Formula
  desc "CLI for the 514 agent-experience platform"
  homepage "https://514.ax"
  version "0.5.1892-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1892-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "58d588553de486651e329b1e936df938fe7e0cbc816a5cb38f5324cb28cb8fd7"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1892-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "cd58e0d2e53bd5c76b27f261c3dfebe489b5cf038bacb9e643f97239a7036fb6"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1892-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "534004582b7742622e4198fde32ba4b57d971f90bb1bbf156395dd8a195d2244"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1892-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "040f2ba64f4829bfa5345f70e597c0068c60499bb8e33f534bb8749bbcd6acef"
    end
  end

  def install
    # brew fetched (and sha256-verified) the per-arch archive
    # (`axp.tar.gz`), whose only member is the `axp` executable.
    bin.install "axp"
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
    # Keep the smoke test hermetic — `axp --version` otherwise pings the
    # update channel, which brew's test sandbox should not depend on.
    ENV["AXP_NO_UPDATE_CHECK"] = "1"
    assert_match version.to_s, shell_output("#{bin}/axp --version")
  end
end
