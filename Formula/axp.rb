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
  version "0.5.1910-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1910-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "39a07192aa651dc3773fd94eb3334b53492d58564ecc2bfc4d240ed81f87a3f8"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1910-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "7e8df3b6eee09ec6b48155fa01b410f5a41fc1be5a72da4be9f0a3f3f9b95824"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1910-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "af32f6ef97f6abe2cdd45225f0b5cfcbeb3486f5a956bf6a0dd5087b0ca39378"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1910-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "b69c8a20f50e6026a7570c1029ef0a97b155b3df28fea6880a61fa488ea6c410"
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
