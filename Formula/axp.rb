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
  version "0.5.1821-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1821-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "5033d49cf3d5b96e69a5366ebb6c4481c6162943e86e1d8f086e0fb9b2255d60"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1821-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "c4d7f82445d6a3486dc159ac940e198bc4434cf70c788edba544160e02b34804"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1821-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "52d26d7928a28b6cae5fbfeefa37febb8726ab835b1f08b15520ba3dfbb0da3c"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1821-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "75534bb1763936e36c8ca1143a015a3d29fc3a01ead52a3398dd2e685848b424"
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
