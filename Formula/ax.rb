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
  version "0.5.1964-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1964-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "0c50029e25944c462bf7fa9bb901cbfe0dc40cbbd931ba3917a628fdd13129df"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1964-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "b0034c88628d74d15539e1db2ae0220a75b5585e153c0792d529f2b0a70ca9fd"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1964-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "6faac762e3e96fc999414b48096b56ad248bd956901c9c339187b18d278c3afd"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1964-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "33c0731a6fe8040285e4f622026fabbafe315e9af0fe821fe974f0dcbb35994a"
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
