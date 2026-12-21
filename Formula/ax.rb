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
  version "0.5.1949-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1949-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "22900c3365ec2a45144ed309375b3111bd31e0e7662f885a44e1ca6d991529a7"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1949-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "fb81c5ce0d76dc8f1962bb1660a34ca8b7331715a661e1fb203956dce651ac81"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1949-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "6236a8eed3716ff5d4b6d95f447cf547e8b3e362abb4f2edae05680393377f92"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1949-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "18517238a84fc1905838d94bcb132a48ed05585e374652aef7845d66ace2e05e"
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
