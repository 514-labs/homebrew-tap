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
  version "0.5.1971-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1971-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "52f9fe4e1637fcaf1bf78afbef60fa5ed3187ef72827c802d7afc05aeb54a8f9"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1971-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "0136b6ae37f711ce73164f1a50007f954bd224bf896025cc0480b7544b0642e9"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1971-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "3ff2fb7117fc64431e995db586b8f1bdf47941118cf544a7b873c45f143e714c"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1971-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "fe7d2789dc6b82d13cbc0ee1a79fb37a798a97bac5e85c8263e322f60342a7a3"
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
