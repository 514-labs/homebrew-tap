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
  version "0.5.1900-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1900-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "7fc3de25976de84d081697a769276ac01815236949166a12fae00b4c59dd205a"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1900-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "d2c428067acb9d0ab465120a45288ce4b6ef9ce25167a64da93b4c6c4f8cd297"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1900-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "4f19d774d2036eacd1c4bc9b49a85e0dcd82eb76e8f548ca42556430a6314efb"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1900-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "9233d07f33bfd85f2f71b9861bf4ccaf958a6c81459d845f287205a252f046e2"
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
