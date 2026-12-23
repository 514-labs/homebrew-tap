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
  version "0.5.1991-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1991-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "654bed94500e226a3e73491302efb0ce171a1a15bd5e13f2e9e1d89db6b97744"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1991-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "5a60c5ec7720fdaa7a416ddb6c6cca518d8708419017c12c57f9b784dc52bcb8"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1991-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "741bd42fa37ee455807c087cb888324ab2ef24d738894babe65f0650f71e730e"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1991-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "5e70c14747c84283cacfa9c1763087a87e12ed5b60500bf540d2bd7bc77046e3"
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
