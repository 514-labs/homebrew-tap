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
  version "0.5.1946-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1946-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "a7d9326ca47aad873bac9898b94943461d648b98c905b2ec6b3a7967f5010685"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1946-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "83bc05b43d377f2a70945ab5284760de2a53aed73c74abd498c6b93b04dd2a07"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1946-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "94e9035c484b48e697fa6584d796477490a3960c59e997d804630040136f6e19"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1946-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "98893c3003952185598d9ed374ce7bd44a6049b2f9e904c7bd56ac0f31e5f029"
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
