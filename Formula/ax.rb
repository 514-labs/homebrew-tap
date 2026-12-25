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
  version "0.5.2014-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2014-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "85b415fb1806ee8f116457127101b0da74da237e54b99c62636eb3ac999f9914"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2014-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "afb7f4564edcf99dfd2957acb0810f1f417e060ef247c51c7e4144949153f140"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2014-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "499e92fafa374136953984160f3640c9577013ca9799faa05f3fed88ed9bed89"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2014-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "e3b1f7d7b77d9cfa8eab72bcdc98d866923f21329a8d66eb5d3484ec713f672a"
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
