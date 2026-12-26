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
  version "0.5.2024-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2024-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "012887cc28f94e49cb6824d7cc2ba9ee8d906dc2eb40d5bb91f2b484dbf952c5"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2024-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "4be71ddb88fb185a06614f185348dfb6b7e0a3c9d0926f947f69e6b71d2e6749"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2024-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "dc4bb6bd52fc596f0231d5301de949a977ad19a46dc4820a9c85d01b5d7f978a"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2024-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "a419a369f8b0c44439c12c3328a451927c820eda6d85c3f4edd2d0b5c8bfbffc"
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
