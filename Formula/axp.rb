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
  version "0.5.2047-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2047-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "839e3d71a5b4e49efcc308920bd521cfaee1ca0862e4776838be4c0a48fc7b95"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2047-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "e2d66f57a0ca511b8bb33c5bd7914bf294aef593514bee81ba15a442f1d31084"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2047-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "bcee051d39dc832eb1093fdf7ee2347476a2ec5e10c63b3564aa928af91a5cc9"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2047-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "3eb91b05c66c49bc0c1805abab45d1c71785a7d3ab49a3ce39050e5549e8f4fb"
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
