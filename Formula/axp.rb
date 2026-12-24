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
  version "0.5.2002-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2002-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "8b2684caa4726f6d1a7e019320ba604ccfc06386e60a12b757838a2b4fd76119"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2002-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "20343290c7ec7b3586b7826a4820836bdf744222b0e83e7adc42f72d35c7a3f3"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2002-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "36b6021786b0dfaa5cf637fa35103452ce0dbe454a635947f9720d162bcff08d"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2002-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "d8fa2206c1b42570caadbaa97626611d54087b5458dd1b63afcf5630e96f26c9"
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
