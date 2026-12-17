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
  version "0.5.1919-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1919-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "772208df4019aebe705fc732a6724a6cae173456f613159600a2f91a93f5f70a"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1919-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "f2768349c996e7f1e86e7b7ea59ae3930d0c789d1c5a049ab0b412bb62bc3057"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1919-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "fb3d2fc18b6ab2961905bd37a07e831378b18df970377224c59b1e574d82aa5c"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1919-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "53947c56a1ca24f4aba9e69207e4a5a68324acdcabcfff8168fce0f5dc99ef56"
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
