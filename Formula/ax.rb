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
  version "0.5.2086-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2086-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "fb557d6c52006a7844c1b5d0a70da6a9c91880b70a3a7c96745686e2851428b8"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2086-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "a80104a2b778ecb4d09c92b6d13f086f033f1b51c437cb18d25bf31024710ab7"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2086-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "485baab1b3650e8a5ea8d7295bfce4713b0474a79562904b546b30b95021c9e0"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2086-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "4e6213f7877576f05c186c6577f9bdd29f7b19560a33c541187f98860c9141cc"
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
