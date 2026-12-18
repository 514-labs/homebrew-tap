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
  version "0.5.1929-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1929-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "d676dfaff1b1e0e71e80300de581d201149dba80cb3522249f881a4681e00311"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1929-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "29011e45c890d196e72b96131c44bf62941f12699a826cbda1a917d600419028"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1929-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "34e7579bcf1b7e66cbba62a841dc28619b0e4458c3c7d40eccb92a5593a28a26"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1929-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "32e1a6b80c3bfcb32d229b3063b4f9d25d14f3375dd9646e2e8ec64e5d971374"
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
