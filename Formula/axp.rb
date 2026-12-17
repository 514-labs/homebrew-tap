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
  version "0.5.1920-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1920-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "6d8e99a3c27e29e389f0e534286e325bd1bf341eec84ea66935e2206bdf7b0b8"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1920-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "d2e7a1e6b4bd2de42d8d8260ded1d22d8627077c3f687d385323a68148270c51"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1920-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "753d9271958fd1a9c2ce2a6a1eae11a42f624121246a38f400c04ed962757486"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1920-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "d4e5447cec1e4b8b7aeef643756d716a64f1c5515fa53fe14ccad94ec4de73dc"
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
