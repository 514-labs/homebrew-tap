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
  version "0.5.1912-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1912-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "a8a895ad9d35d8b1d5e72324e50822116d55111ed8b2621a83b0c8f8a25bc4b2"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1912-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "aacaac7ae2d321683927c4c5fa5695fd3ba30d95cf0d3b764cc6859b86aa81d8"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1912-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "ea3a449139340dc79cd375b307f06d6b38c5e3dae8586e0eb8c3270d18b61261"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1912-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "de1e54da461abfcac9cd4231498a6856fc25900df64654873ce60df7d107ddd8"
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
