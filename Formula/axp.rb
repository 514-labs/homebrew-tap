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
  version "0.5.2000-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2000-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "17ece0361565b075c678e233b27a61b78e936e1938ab80d8ee5d6bf5c2584131"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2000-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "3eaa89ae4c5ed00c4beb96e35f45edeed2c8806ddcffe3b8265c1d9b25570037"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2000-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "4fbe65f53f9e07866dedf01f0a9b44564a25a0a16142be7ede43a7f02241ba4d"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2000-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "5e82b72ecf8d2ac28e0f93120246011f8a9b047d784bdfa6fb505d539e9a7154"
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
