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
  version "0.5.1951-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1951-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "5c4c6ed78696affe8ffa3744aa2696f7d90ad99dfcfeb4bef3374f3d4da3e83c"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1951-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "9a6a39ce826a03e5bb769bf3ec1a65ad3588dd4b2c8da7698d889e8dd2cc9750"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1951-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "a2a926370e93d5602369b662fa2fdd8f94b12963c6f3d09a5ba55dea7b1224d5"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1951-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "d2935eb4638faedc25dad7d86232e85ff1b41f86cb9fdda296dc7f9e705480e5"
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
