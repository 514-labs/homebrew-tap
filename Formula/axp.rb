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
  version "0.5.1965-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1965-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "3a755d5909ef449ba6312a57df9f40aca2f30355c16f49eeb88b88892d1d24d5"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1965-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "364a57c1b75805a2e9ca854164c843dbecdb13412ced06d71fc0f9ee1056a654"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1965-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "be2e87ef48767204a14c761128c5eb45c73db37d7e9e7e20ac400d90a46590ac"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1965-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "c16530d8a5b9d5e74952b9e815d1e04bd3d0af210f5c0ece79425a055ea74388"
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
