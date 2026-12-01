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
  version "0.5.1815-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1815-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "60ed53ef7b2851f3ccdc8182bff7ec3e6115a78f6c3c23c39c6d26f75df18df3"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1815-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "2fd869b519ea85249e5037d5f8a127a374984677870dedc900c07663f62f86e1"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1815-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "33051f7cc2dae3cfe9a0560f842097699707a64ff3c7cc908042ca46995e3fdc"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1815-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "d397b8e711839c0811e24427b5eb3fff4c077359a5ea05c146d06e65ac905f3a"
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
