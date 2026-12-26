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
  version "0.5.2028-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2028-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "69477cc8f95c01b46669cac2e8a95a3d33a5f0cc36c747866d4b47c51b6d11a4"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2028-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "73e539fdd99a7fdb4417f1f21c98918a458d784e7a019dafa5b5fec40ab8154a"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2028-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "099b3d42c701e06f5cc7fd595aa7e8dc000792c1ddb66f2ee2987e09f61fdecd"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2028-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "f225bc3a55f10fb2c56ee7c1ea79a84351309353db088ae820519960a82a9113"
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
