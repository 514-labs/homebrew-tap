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
  version "0.5.1975-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1975-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "bb1a37d5692c8553c643629357836f88afc1ed5dfbb39d0b9482a3e50fb164e6"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1975-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "296314a2c62c4fcf2e2e9f9650d4fb005db4325b2612462a1684c0e8ef27b1c7"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1975-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "1c01daa93fe229358017883b29321345d74c7e8eee45fd4a3ea65ce5f415a72d"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1975-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "7592bd63701cb6c48ea79aeb00260e291a7281ee5877610497794488c900d1b6"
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
