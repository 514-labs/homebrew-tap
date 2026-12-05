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
  version "0.5.1835-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1835-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "e40c983ef81c48f663f761dba51771de403e86ddb845ffc718ce79a726cd621e"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1835-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "2f0b7a23078a2a7d18015d82b4fc2913e78eb94231b0d13d2faff42982d8a6cf"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1835-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "b31ca3bc1e62a05e78a3b4c554908a894f16682d4015ab6b9712677e1595a26a"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1835-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "9f0b0f3dea16fcadc459f2f47af299cccca3eb600369447a1e9888b076b5564d"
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
