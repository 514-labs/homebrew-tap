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
  version "0.5.1961-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1961-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "832e79edc7866934d8800d14621e7a945fe48c5e88a6b83b419782ed93331a76"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1961-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "864a0ee089415f6c7a4faba11f3dcd01d04045dd97c8d4bb5b429c940cdfa033"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1961-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "75ccb92f765f6d062ef621fc648ee4420a923baa2c7aa8f695ca8816dd1777d3"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1961-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "f4054703f0bd5e73c68f11fcc381de82ce4ebcbae75a04ec92e23c049ca5c686"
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
