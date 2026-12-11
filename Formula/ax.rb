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
  version "0.5.1851-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1851-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "5842a75a1162cf00b8d3a9097848148f6cc10da5ea0e088485ce855448e9d5b8"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1851-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "88ecc409afbb555ad5203059890e26bc94b6f96a9f91e9f894d7c05b2ac703c7"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1851-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "9180d419f4f966b5033d8bda66462b32caa85e180d94f216090841ea43ae37ba"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1851-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "cdaef096dac68d9d3e140883a4ae85d63506ce150a88f15e46409b5d44649bee"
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
