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
  version "0.5.1959-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1959-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "dcaf7cef82ed97fb51ee39c6de0c5810a1fed0eab79e66b78eff8c6c1de2b8f8"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1959-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "8e462954f733ee31c05af9e91b014c839790eb75b7f58c1a259856f585b8268d"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1959-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "aec20c88c611dafffb33a113442667ade6b50aa76c4f249e804d392dba2d5e5a"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1959-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "1fba6ca3d1ad9a180d3b29fc65207c50f7ac21090f8ed74e7a7fed176082a371"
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
