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
  version "0.5.1955-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1955-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "394a340e7ab0e7500c3ced862ea659a807275c2eb65656e8b4250e46a6ee0edf"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1955-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "a9ccc0afc2cb306fbada64a7c77d7ebd728dee4a95081491cb3b1f5b3c4cbb88"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1955-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "c9c35d435dfae772a1ebc07787f8b8e4e0072eb8cc7a45b00e0363ddb62cf471"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1955-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "3b00ea77c4e819979eea8c593f77bcfcfbc5d6a682c9dfac3be9b72ed9fb124c"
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
