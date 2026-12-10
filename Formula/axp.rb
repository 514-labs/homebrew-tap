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
  version "0.5.1846-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1846-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "0e054ac231ebd2ec9aa218ed68804891b928a5661b1865bf10032e520b6a0e79"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1846-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "7b436dfb6f309c63043beacbce7fd179daace2308c36fc0798a8b21ac8c32fc2"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1846-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "08208569da5f860f32f3f5a09ad6ade31c18ba0bb76bacfad5d3d23c4c754dd8"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1846-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "5483dd770020e974e5222fd088ef87cc23d1ba450db1043fe20be4508174f9af"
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
