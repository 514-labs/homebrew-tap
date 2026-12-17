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
  version "0.5.1909-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1909-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "641edbe06702b86344dc836af6e51567137d961aafdfa05d28e515c130436124"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1909-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "fb12d3817a506f25038c6549d1d64a6ae308bbc0434d28c7f8b2c911742f4bc1"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1909-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "dea84d5268fa84d24ccadb8fc03cd572dd6553348752da28ba532fa5519c3975"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1909-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "90c0d413796091a54e06b8a6776a12a00c9cb0d9ae85c1d39becd2b5ce33e6c6"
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
