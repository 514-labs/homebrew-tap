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
  version "0.5.1820-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1820-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "57f9fa838d46d50c6897b6600594e415bafcfb4d8f9bdab9d29f721be34f477f"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1820-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "9489c86b896919cd96a96314a0ed6aeffa18b98c8556f19f630f76afb8822b76"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1820-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "aef2e02c057a421dcc19e7c1f9a5a41bed96e7467bea36f73aeb2cdd872a7b43"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1820-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "b96480752d363ecb2a0a4404afbf5e7d8e9f3515b40a18efb90c0df6e116bd3c"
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
