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
  version "0.5.1811-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1811-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "566d1da393e2996726dca685cabac13a341bfaa4be88addea8a3739186c11f8f"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1811-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "50213c2ab81c2e93675dec147d19de3a33f01ad675fdb532642bdd1aa5974d32"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1811-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "be728534f403db4b191e50343b764d46733b5d5b93e564c6503dc2439bf67272"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1811-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "d156f030f70a3fb4f0b6e4ed66e0bc4242619dd0785e1b0414a37393ace03b5c"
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
