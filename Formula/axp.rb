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
  version "0.5.1854-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1854-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "1cfc7ab9fe9dabf0604defe392bec40b9981e84ff00e030e330f95ab0359857f"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1854-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "6007311961de7c9a55145d236f54c01299d69ad77624c36e3cbe28fc84a497ce"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1854-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "9d7091175fa3619807091c30abefc923062dc01234821999ef87669254c016a7"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1854-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "b30f25539f10620c7ca974d3804b0672cb3640f0ef8010ce6ecfc89c339dd742"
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
