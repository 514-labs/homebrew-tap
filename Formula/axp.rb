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
  version "0.5.1849-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1849-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "68d4d5a43b8311b76ae62e9f05615625be8667d3bc499fb2f7e19f4dd3715a2d"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1849-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "4db44b40941fe02653a4405b333c0ad1bafae5ce18848c2c4c1a61952bad04bf"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1849-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "730f6b48d468229155903a5f04d70af21ee80fa785f089eb098347ff62de2845"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1849-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "c04bba64a9e7cc68aeb35fd0b30224510b23eee687405c45442fb7d01991c576"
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
