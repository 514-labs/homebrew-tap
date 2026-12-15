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
  version "0.5.1885-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1885-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "8e1d85caf6699d7581b0e89943239ed9efa07c2371ce2c7d1efad6040d6ca0f2"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1885-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "7c20bae2de949783267fe5707693c55c0b28fd5d320dbb8c670fc63a74547120"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1885-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "fb8a5ac1acdffda5ed3ec4a736ca59176bf3d1e5c809a9a63588d32f1d273184"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1885-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "953b84ee4c13216e439f16bfbde5b1bc148e9d7dc908ef7ef6b3185f60ad5d8f"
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
