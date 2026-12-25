# typed: false
# frozen_string_literal: true

# AUTO-GENERATED — do not edit by hand.
#
# Regenerated on every stable `ax` CLI release by the `publish-homebrew`
# job in 514-labs/axp's .github/workflows/release-cli.yml, via
# tooling/scripts/render-homebrew-formula.mjs. Hand edits are overwritten on
# the next release; change the generator instead.
class Ax < Formula
  desc "CLI for the 514 agent-experience platform"
  homepage "https://514.ax"
  version "0.5.2013-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2013-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "526021d468aef6e02b608fe70920d11a181f9f60d3abcf64ff37c85d04b619f4"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2013-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "c7c657a9baf220f1c789870196d2e86ae37f30fb72866889f38fe1f331c3d3af"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2013-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "c2df23aa6ea9e7b33762de97a30f743bdcb4adc1d1542299acf4dd8869e68148"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2013-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "2d7c91949f7c5780e91bfe485354f6d407a9f1c6260b8c2026722a1e3eaa52f0"
    end
  end

  def install
    # brew fetched (and sha256-verified) the per-arch archive
    # (`ax.tar.gz`), whose only member is the `ax` executable.
    bin.install "ax"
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
    # Keep the smoke test hermetic — `ax --version` otherwise pings the
    # update channel, which brew's test sandbox should not depend on.
    ENV["AXP_NO_UPDATE_CHECK"] = "1"
    assert_match version.to_s, shell_output("#{bin}/ax --version")
  end
end
