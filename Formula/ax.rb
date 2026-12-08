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
  version "0.5.1842-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1842-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "9de3fe8864642d2fe2d1810abd042cd1b61083d6359f215f640687597b49b7bb"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1842-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "64dd953de0402ed3719f7d3a316850ac50921c83a08ed5db68d0cbd72ac836d9"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1842-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "1f8d3b6fea36eb8b9564d6bb2f7005697cf9c2f9cc531cb77fd3e11ca938ca6a"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1842-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "b5cca8c3d5551e7dab3c7b7ef8c7a4df386fc4788cd738f9014b17789db2606e"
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
