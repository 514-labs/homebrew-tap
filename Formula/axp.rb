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
  version "0.5.1808-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1808-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "331b245ca7bad7a5344791ed4ab1c7bec234e7e89b95bcb5b16a2645f0ef7393"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1808-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "2c3408d7c913df5e9f32ae329704cc659de2cabf633d3d3b3a28539051522172"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1808-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "b3c3f3ebb149217e832843a1dcda4c7f858cb6f4d5eccbecdb70a779478f5ca8"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1808-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "b159e76cfd0f6ae2c6ee5adb414db0b8971cf46b4eca18e6338bca66762b930a"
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
