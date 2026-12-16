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
  version "0.5.1908-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1908-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "fc6fad799408bccc36ea46a60696f14a4a0e653a5d916a97d714f0fd05f32f30"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1908-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "5a1fdce33c5a3b5c55d9aa78ba9c7457db72f0f91dcd745d34603763bcd36850"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1908-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "0f8648d77785b877ee4b2d6bfafbfb9d5cf6d3926efa6a803083bc09539339d1"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1908-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "4a27970194a979af4f1c9852ddd7f72a63720c3a14012dae50920547f16a5cdf"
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
