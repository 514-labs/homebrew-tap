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
  version "0.5.2037-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2037-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "a0e9a306f8e01f6be08c928df2715b04becc917e869bdb039d63765a968aa8f8"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2037-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "372a2c517204c40f8517f7041ed3f639bbe6adba01e373bb10ed3119ad4d31e2"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2037-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "63154a429dd87dee56e27ff436e126b611d61df3dfd4bf0c9c15a0d916fb87c8"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2037-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "aa4f4e12f021a04298945b9f8d38e39e9af75d690e956e84cdb42f54ca7ad58c"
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
