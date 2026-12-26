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
  version "0.5.2022-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2022-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "68f757b814195c3c407c61588fb84113e3ec8180a1db0b036b59a4b43a583a7c"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2022-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "0373f06bf29df1bc75ebb6aa6d9d29f1102ee8ea58fdbcdbd7cf6fc58d29d88d"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2022-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "bf587f37b7a2d0ef0669ff2fefd161ad238d8169e939981d6cf778e95ca65743"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2022-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "649ee17160b15651076d2627b60e67c32e4e37be271240caeb1f1f5abdf22b81"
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
