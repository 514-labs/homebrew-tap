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
  version "0.5.1897-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1897-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "fcc69696160b5b92607db5d584bd2aba375628145cc993cf2d5f27088d47b8e6"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1897-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "3883f57153bf1e17a38af9ba2baffc0b0ea9c99299b64be4601ee8f9ba2a9e9d"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1897-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "50551a43cb7089d5604bfdd5c92b9305075c7a138a3f39e2263133c415f5443f"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1897-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "30bd2b953140c89f3b503fc43f9d5fb395e53d9d8feab57851c6112058f25775"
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
