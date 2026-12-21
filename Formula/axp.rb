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
  version "0.5.1952-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1952-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "7977fe2f4c7f715e1065af35504b20f050b3e41f649fd0f3b0d03e859ba1f7fb"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1952-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "504e18d2a0d4e45b70f2f457b477e1d10f605c93c74af26ff11c0d6ee5dcf00a"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1952-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "63bbc877339b29c978b8c48fc52218c4ff430f8593b2c743bbd1a199396ac559"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1952-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "41035a4b7be382d29f6dff32bc8f04ee9f56e05b4cebd5bdd61206a047c80546"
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
