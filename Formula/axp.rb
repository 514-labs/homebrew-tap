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
  version "0.5.1932-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1932-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "a6ce89185c8c306da0ea354eb7f7b1b7fd73d5a79fcf7d4a693b396402599be6"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1932-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "f66435208e3a23eb241ddf688d7d3957197b5e99379a694a96fbe28ee2ed4982"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1932-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "37d5d2b58576b361a356bed0b529a627eda90d98481292c618200105b64157d0"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1932-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "d4b9eb8eed37f3b64478905c132730b8c07d4c8d142d02e01b28d769bc4f301b"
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
