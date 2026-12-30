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
  version "0.5.2073-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2073-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "b91af1a94b8f732d3a0494eda6601525082f951fb470720f58cb1e14bc116372"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2073-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "436abaa2f528e6659613bc604ad2883a95bd4fbee3c94cf645d05616cc6350da"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2073-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "01d9494f553fb78f86873f4681781304926449c7d51cc3168b262492afbdcb15"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2073-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "957b523017a65b26e07526b3b2d5f9f975f43b8662045fa37a9927eff9ddf98b"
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
