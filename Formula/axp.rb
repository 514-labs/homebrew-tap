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
  version "0.5.1972-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1972-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "2ed1823bd4a8009396f2ced885eac5e4fed062de2418ee1f94a914bf96636913"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1972-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "23d60b07363ddd35ad9eb6d4cfb40e4888bb14050690426205fe04cf456caf62"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1972-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "d52385a6913b3de4ebaafdb7168f35a46530cd16d0da9557c6c67e48d0512c2e"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1972-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "7d2ac767c2c082f08be0bd282e1c18ca6347ad9746c4f06fb31904fc6195e60a"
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
