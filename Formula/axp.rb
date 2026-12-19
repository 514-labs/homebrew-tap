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
  version "0.5.1945-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1945-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "1d2bd5c7cc33abee2ad9a9621c2b6b71adcaab5b27b1d748118efe2ee2f0b143"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1945-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "af0f152fb64ef2f2c4a84d309b3b0985b974678af80d45139dd4423d2a3133ff"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1945-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "2827fced3c110d48c05673094a81cb851f000f2c347feb4042f7d58dbd386413"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1945-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "84d7de7bf863ee757dffdc5d65c29d75fbbdda5ce56f6320296debea5995da97"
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
