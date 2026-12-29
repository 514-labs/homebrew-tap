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
  version "0.5.2055-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2055-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "9eb55fff22bcab25c8f1f9120b0734133a9b1710d8b26440c73daaf034d7c45e"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2055-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "e6c09a614bae652f2c07b64be0f7b95a9d3be104a0d4b482ebe0ffc236333e06"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2055-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "45637124f9657d5a377b9c441b823dcee35c94f8bdbe753b8a9f18ed95d2fef4"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2055-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "e219d2071b8405f815687957ceb1e7f1f3a89e81cdc40af38ca9749687a7c4fa"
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
