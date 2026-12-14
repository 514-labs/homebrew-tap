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
  version "0.5.1877-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1877-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "850c7a03e176008277a97392f8f6f7c1899ab20d99c1514a8b980e07b2a61f7d"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1877-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "a0ba053aaf0f27a9ad7462d81d23f06cc5d544b15119b7ccd90f180a7fbaedec"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1877-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "c18cf4771b72f34abca5f838deec7425697ac541cfa792ea8fa82bfa26ecf00b"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1877-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "6174226dfef2c1132085883a4a708e4fd85ee74b01a448909c3a442fd26bdf96"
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
