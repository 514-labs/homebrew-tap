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
  version "0.5.1809-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1809-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "1d0732fd7f67ac3802fe64255041866fa99a95f9fb3d21eb5e905d328a3164a4"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1809-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "84b943e76fd9aea98e438e6e4145cd89b83d2f844cd536831dd80d5b9fe1418c"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1809-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "3aed3186ac7208b70aef3ee55ff45614b8d62f91066ba2ee3931047d6e7799c5"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1809-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "c370a00085cf251b322f51ec4423ffe1a0495e9b10ecca0cdde8014010d00b68"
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
