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
  version "0.5.2007-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2007-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "c153d09807f2d713210d26b5eaeb46b63c0bcb2cc27f817be7a8799217c3f359"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2007-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "8b1fbf4d7aa8908acd012fb0e7bb4c1346a3759fe48d6d0320a8192c31a99d84"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2007-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "5fab5a59152763a22400bf694513bf4c20e3ee7f6f190554cc7136b8f63d1b69"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2007-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "f6f5534150c643e1c01f8af20b05808f4145cfd02286e0c4821ee26b9e846778"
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
