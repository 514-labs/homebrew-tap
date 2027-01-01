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
  version "0.5.2082-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2082-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "ba2d9bd1e36038c7ef1a4c33beba718814a8e48d47d483c1f5a9809481fa881a"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2082-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "c945a8136d47e16be4c7c5318f52ee65e8135cf44d9cc44e27c3a8f88c923408"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2082-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "bb7ca3585fdc336e0a11861f2687dda05e892e835beccada063cdfdeaed6850e"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2082-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "25e819182c359a2c64578179fcf524b8a18e37bd900534747fcb1adb7c530632"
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
