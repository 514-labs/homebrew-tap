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
  version "0.5.1920-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1920-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "35fbf9187a4ae75f65af83700ad71a4d8e5368c5e00cb80e9e3b1bf888041cad"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1920-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "3626e1f20004ebdedf2eae3ce52638ec39b6b2506a3d84770875d3176d12ffd5"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1920-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "2cc2ed4e3e88fa72b9f4c525236034bf97da71f3a177a8305255e714f5167ff9"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1920-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "76df9b52e2a6404b281f8e9509bdfb20fb9871175a7b43a60102718a3b726e66"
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
