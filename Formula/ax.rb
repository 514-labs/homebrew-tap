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
  version "0.5.1873-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1873-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "e8173292ae266e6da022cce4978babae0cc5f39db4cae1ff6479ea1d5ce54026"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1873-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "f92826032d635cd1e5c9cbb44cdc511960afb56b8644cfc4c00218731508cc0c"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1873-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "9ef0678e937bab5ddac8a2ef89875fa2338c9c1d7b01d2ee35ccd9ca62596e5c"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1873-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "cbb61d17046db9ff3cc09519de17f1be3d2d6246e84fe50c0d159d989e1c8f35"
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
