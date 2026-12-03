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
  version "0.5.1827-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1827-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "36cded41520bc278a20819ab7618bb53f0abaaa0ffadf3c6c8c2ffcc99bfb7f5"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1827-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "df9e2a75b742040d2494d0b7af0995967f746568ee33309ef544bf8c3401774d"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1827-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "e6bbf4e33a9d8da2e7fc6a11db749864b516f44c07bf5650fabc8f7e18b51e9c"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1827-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "58b6e87d5603f6081a1c19adf8ce50da5505f6157e84766fff95dc41d4f0565c"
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
