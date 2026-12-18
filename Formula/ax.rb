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
  version "0.5.1933-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1933-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "fe39fbee61fc00e3294c29b5dd811b5b59dd18c58c6723469e6c847ef10d7575"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1933-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "b582bd7d6193bfec3096748d3b869bb44ca181f889853b20395fa6bb1977f24c"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1933-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "024680be4e79ec91968b0cc02ec44e297b7e9a0a86c78f398445db0fda5d3de1"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1933-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "35bcb623942803f442987719b67d15b5df5a3ef67c674e29dd8f29abf724d56c"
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
