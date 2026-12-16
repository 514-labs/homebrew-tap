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
  version "0.5.1895-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1895-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "5a81a3e698406805965456e02e26f2f3ebc7bfb0bbf99d942b4cd94296cbb5ed"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1895-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "fabf0c8656a0ffd299fdb779a0bc35f33a963393ad68e916c582f02f32f9f779"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1895-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "9d3f5a22fa060be440aeb2e4fb649c460f1e1330c2ab78cb16dcbc5feaf31b03"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1895-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "6efc501e542e7557a9e5b6c74a09b26f78809182615b891be8d70dee25b81a91"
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
