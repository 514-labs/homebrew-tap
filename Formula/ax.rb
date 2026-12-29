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
  version "0.5.2062-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2062-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "0b9ffff053e5e7ea2c2eef8542198ab91c4c44f0faae4ab7fedc9a84147167c9"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2062-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "a27eadfb1687f6b98b0d15b73cc0ea3ac51beeec66f0d1fb25219d8c178482a3"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2062-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "bf74b42f4dbc99a4b7f72cf0450819e03e6fa7cd0ac91ddcbab5a62254ead31c"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2062-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "a2459445a7734cebe104adc8dbb3c17196642cde9dd59683dfd52dfb87cdddf6"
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
