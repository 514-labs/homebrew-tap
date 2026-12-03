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
  version "0.5.1828-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1828-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "6e078652f38c4508eebd5893108f6edbdd5d1832f8ae864daf9b484324ae26b1"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1828-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "8294c75ecc6a736d7334ae5a0f5441fab7dc8c020be3c159b784e6d917a99fce"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1828-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "494ae9d4d0a0249fe0e707bda135c93e37d1b9bdcbd0ad9b8c1bd1431e295b69"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1828-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "219b175353d9c7c7e0781361e3a18ee511d84b3ff0f6ae8c8dc2cb506f497f68"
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
