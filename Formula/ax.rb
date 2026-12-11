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
  version "0.5.1861-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1861-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "988e3c0b3c220a8997dded2f9141e575e4eb1971de85250a8a82624d95897814"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1861-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "26cdb35895895c63ac6da4c4a95757fb46ff2d4096963fb943d4520af190f3c7"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1861-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "2061d40ee9e16843741e44f9afcd4e3864d4c876dff2cab1364f828755ec317c"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1861-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "fbbbc147e513ccd8f109a98089e746d8382d851afdd7ae55bd7c1f004114d79c"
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
