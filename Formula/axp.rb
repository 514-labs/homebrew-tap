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
  version "0.5.1974-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1974-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "0b3e8f1590c9c23c59a151bd52924c760afb03c76777c601821627c99ed0e96a"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1974-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "d46171679347b2f4cc852d2f283edaa728db702967a1f2a0f9625ebf697e1a22"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1974-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "e8dae45faae2ed690448b9a686027676e07977978c409ce5ee3a582071b15b07"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1974-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "02bb19b860a3ff984c1265d1370404e290f324fe5c44690556b4f28a1f9b2035"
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
