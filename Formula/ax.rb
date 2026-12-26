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
  version "0.5.2025-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2025-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "4fcd16fd0cea2857a8382db61cde6df0c0a4ebfa59b4d5e6a4c96b5af383e9de"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2025-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "5a0dcf0c3f2678f6c21d3732c7c30ba73ed91283887e1652b6307365cc5a96b9"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2025-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "64a67265e700ed12d63a510dfc8c9e25f61687dafffd2625f0f4c5f955525d81"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2025-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "e9ed792edacf9971c48f55ca35f005b42d02d255b0132a232f8667122ef8d54c"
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
