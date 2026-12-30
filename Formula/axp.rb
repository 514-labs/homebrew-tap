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
  version "0.5.2075-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2075-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "c0946c7481c2d25717b0983bf6de5b867d2e8c55ac1cf87d07826824ad5e6811"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2075-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "a43ea4de513e493ea5da7943bc6a3c31b307ecbfaad7e83560d97eb1c106beac"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2075-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "d1536c1c965f03c040559ea56364bf438db656c3d6135bf1d60a7791b79ef1fc"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2075-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "7889d7ae4fad9983b34f820f4445d1217394b9d769bfe40f0eeb47075a7bb17f"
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
