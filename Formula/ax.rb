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
  version "0.5.1854-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1854-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "aa0f827e45ea6c05554602b071dd5eacac59f9accb7cbad7726c487173025a60"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1854-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "fc0962a23cc17bb3a670fcdbb9f5f79d93756ee3cb0e46690c219ececa4e898f"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1854-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "1ced39ae267fa6ccb4f91c940946341ff22e17954cd1e45a0c983ed01da71b83"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1854-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "4089e77fcbc13a6c225d951fbadc7d869f8e1a745884adbce5922e972acccf84"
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
