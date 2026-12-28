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
  version "0.5.2038-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2038-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "42870c4c37062f9e22790649757b891ae2e505995a0292812e87d40e50a9d3e7"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2038-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "cdbdf4cca917a29de9b5e89f9f817a89c53b0c307d3c26d2e3ac2c3bf44ef56c"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2038-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "7a9cef0032ddf568ec3adfabae7e627b10bb9240ac035d735d92207cb45c0a53"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2038-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "5b8a18c019086876cc2100973a628395dd44ef06da42786e323336d28fe19f92"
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
