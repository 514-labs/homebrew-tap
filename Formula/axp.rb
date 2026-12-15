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
  version "0.5.1878-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1878-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "a2f3aa09b586f1f7b53a2b13c0b32ff2f19577361c96113ac91c1bd147212de6"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1878-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "2872bc2ae328804f8ab6f3703a131c08ed416cfde0a5afd9c43dc242200776d5"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1878-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "6473946949ea7c164730813b4a09f8c5ca3d6fdc559b72ee57893de559750e75"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1878-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "f2504fcd2cb8c9a587b2c64489150f0c0437e1c2b315a3228175a5867fc0f98d"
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
