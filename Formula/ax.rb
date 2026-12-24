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
  version "0.5.2009-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2009-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "9b4bbf735d7ddd8990bdeff95b46b7f1c5ce203981a714712f23d440361d1e2d"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2009-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "9a106254581920a5c281a540960c80eafc2e7861f54ed5360004deaa0ea08f58"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2009-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "e95ab57d7bbfb6adb5d20e2b5c8af598f607a97b0f68cdb1aae80ca17fcf3566"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2009-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "c9e0a135fe304d94f0f391a4e5a0efe304b2f0d072fe1533955ef500ae8e8f9a"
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
