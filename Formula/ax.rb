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
  version "0.5.1999-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1999-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "27087ca42b60f59cbd1ec7d3dcb9aa76d4f324c8707256d2cf059bc9c0053f18"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1999-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "a9a601ff3fe65b082dd72c6f95e7a3d28650924f98f80af7fc4a066a70c2b43d"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1999-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "f1fadd192061357138aead8026dc48538f7eecf81d4e8aecbb9350e0f058e232"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1999-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "2b9fe47c96631a93ba80effadb5283273c6337a1ff6ee4de156530e958404a94"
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
