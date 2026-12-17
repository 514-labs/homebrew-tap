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
  version "0.5.1911-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1911-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "c9719ea310a5ef439b425793179f194047e53b4afd6535739ba958f10360c0ef"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1911-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "c737c518d90f563d95908e2b706824fc5d772cbf29eeaa24b61ebe5087c8aaa4"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1911-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "5bdc6a4857663835fdef8de71969caec98c8f752915469c4573110828b44efaa"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1911-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "bc4e56e1f9143172ed3472a2c27fc9c4a47d94b49cacb4e284e63b3236db6558"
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
