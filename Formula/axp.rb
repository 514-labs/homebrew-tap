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
  version "0.5.1994-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1994-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "f4219a644b0bb4ba7c7cd18a6e3082feaab300634706b64048ece5a91aeb74a2"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1994-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "8a1bc446b0e08922a0830c99cdf44c74157b9ee9aec57da249c4c99780357bf5"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1994-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "8a90caa56c1f218eaae8aa1dfc0ec9fef746dbed363e5e371d25006089c62570"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1994-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "462217b2cef2eddf813b159e651c1a0bc4bf06b99e9704f5ca6957cb012e5d93"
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
