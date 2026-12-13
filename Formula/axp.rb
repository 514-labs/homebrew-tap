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
  version "0.5.1876-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1876-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "44572962eae42112b1b75fec9e8267a0b035b550c7342ebad0a36e951fb487b2"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1876-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "6bb3ee0a0e36a95cf11a6479984ea56f7f739935bfa90a91b058fe45de42b0b4"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1876-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "44e45ad72369bd4dc02f14f8c4e232e2be625da72a2a52dffdbf256b5db0e0da"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1876-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "38bf6dacf2a915dc7752e919d5a458ca0e4aa719bfc1b08d82b2df0bc171c93a"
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
