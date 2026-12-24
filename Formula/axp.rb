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
  version "0.5.1997-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1997-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "0bb966b6ec850c7cc1bb8eb65c96d068559d62b38fc980d220b59ae31ac4ea8f"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1997-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "6807eff101d576aa7c30ed27541e7e69aaba6ff8147495616e72defdf0fc4e1c"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1997-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "be5cba70c14ba4214c98fc7d886fccba656caf1f56df11dc8dea971fc3515320"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1997-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "a026f1a8d9f5d0f9f8c5380f79a3157fda3119597babd39557278a63a7319cd1"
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
