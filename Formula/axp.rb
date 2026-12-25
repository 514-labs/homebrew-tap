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
  version "0.5.2020-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2020-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "9aa337afe71f215eabe31a59c591b9a3bf59bb6daf36b98deb4b8582ba92e3a6"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2020-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "d1fc4481a013a99caee1b01cda7fa029fed5d1d82ac6eb73e1d1dcc9a1a3bc7a"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2020-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "2576effd8c4e0cceb80c5ce8417fc13e33c5ffbcd58d7f09fff12e8e3658e497"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2020-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "305044a222472457e1046a4249b5a674a51b23ad8b6290d892b74f054bb2c727"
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
