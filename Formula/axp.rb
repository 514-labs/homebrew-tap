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
  version "0.5.1963-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1963-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "acf993f61c58a5e972b91c7eb93951e7b3a3974751749df23651af69a3626439"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1963-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "1809b82272dbbaaa67ea8fe9084caf0148e13c503a3fb1a8fd00997a31966efa"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1963-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "3c549e16b10280125215a67606f60579b3cb340f9379596a32de54e0a9bfebc6"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1963-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "8e7e981d98c243ddc0fa75824d9a3fe17e998cb90313cee4ed034bf1e900b83c"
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
