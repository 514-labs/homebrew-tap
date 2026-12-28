# typed: false
# frozen_string_literal: true

# AUTO-GENERATED — do not edit by hand.
#
# Regenerated on every stable `ax` CLI release by the `publish-homebrew`
# job in 514-labs/axp's .github/workflows/release-cli.yml, via
# tooling/scripts/render-homebrew-formula.mjs. Hand edits are overwritten on
# the next release; change the generator instead.
class Ax < Formula
  desc "CLI for the 514 agent-experience platform"
  homepage "https://514.ax"
  version "0.5.2043-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2043-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "6d51a7015d34e47d7703de1131e56a1e26c82b53a78f46f02f9e6f667a4de971"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2043-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "4470307c408e74d66ba11ddb46a3229b9de2262066440b55ab65f86a71125b99"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2043-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "93f6159e1dad1e75df83c12a7521dad9fd38813323a1459741db2d30ba1fe6c6"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2043-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "69ffee5d1079cfaf30edc6dbdc95044dbe21e4f885ef6fb43f86d75f059dca10"
    end
  end

  def install
    # brew fetched (and sha256-verified) the per-arch archive
    # (`ax.tar.gz`), whose only member is the `ax` executable.
    bin.install "ax"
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
    # Keep the smoke test hermetic — `ax --version` otherwise pings the
    # update channel, which brew's test sandbox should not depend on.
    ENV["AXP_NO_UPDATE_CHECK"] = "1"
    assert_match version.to_s, shell_output("#{bin}/ax --version")
  end
end
