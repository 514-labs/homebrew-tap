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
  version "0.5.1950-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1950-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "e6835b7cdc13b6068242046a14ecfca40b62aef78a6c2f3e29268d5b14dd9e1d"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1950-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "772c1fdf2715596ce5f64d021c91544d50a0ef0a0797ac19be97a6ace39ee870"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1950-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "a0a29f1f5d2df8b88c358ec8cf79477050623374f26926d38cb7b284c61cd5ba"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1950-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "9574cc44dd391252ca82860ffaa5a0e1fcf2ce54653786c6aee7ace697921377"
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
