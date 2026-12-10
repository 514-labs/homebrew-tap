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
  version "0.5.1850-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1850-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "cd3384b4e189d1461789b7e2d1a36c986dda905d96ef83d93b5e6cbb76e7113b"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1850-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "952cc6689b47b9fbe1e8086c9495da55b1f77c428b1ff3018e6fbeacf94a4bf5"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1850-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "b594fd29851dcec01f758a4e5019aa32c33bd5620871205025719e05a6c7a53f"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1850-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "165b342e86bb59527d107abd60f7327387fca53b3cdfd61f4725530be610eda5"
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
