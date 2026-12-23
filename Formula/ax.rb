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
  version "0.5.1977-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1977-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "db9e6967c5d77f0e14f1c69989581c94f302565fdc1b215477d7572c32d8474d"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1977-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "9cbc6cb92e08557614c16a860ddcc9abfdb6f6114e6a32cdb900534343df937e"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1977-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "0f4cf9ce20882ee9a6cff47cd28a956d4039b59021656a8ea7d188cd7139d284"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1977-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "cf6945797dc60a12dac084af7bdb88d4a8c74c3d486d4a004f2b3a4f101e26a1"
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
