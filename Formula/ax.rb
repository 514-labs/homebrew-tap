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
  version "0.5.1852-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1852-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "7348234140ff22800492cacc87a3997cd87d0bbec5d62737ddb47dde212279fc"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1852-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "6acb5f93b6424bf4c5e5c6c18906fde553d60072c01d420e198d2ae80d4acc70"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1852-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "03dffb78cac2d5b276e28659288f32c25ff4da71bdc9bd7202e1c031f7d93c59"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1852-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "0f84e2ac58e73f38793b83ca31dcec6e5105f4adb4ac29149b149272ba5ce8ec"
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
