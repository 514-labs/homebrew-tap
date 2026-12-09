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
  version "0.5.1844-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1844-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "2e06d3e5c78275f0ab20f3f49280d8df2a6d15c193ac5f18745601da93b033cd"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1844-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "8cab57b942e31a9f8748afa9cc2b4dffb27aebb7f86ebc4183691f2a6e87c90d"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1844-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "637e58bed0b377016f20c4f039080277f6ec2281095344a3417a36e5b2fdb9ad"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1844-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "c721e0bdf1d7e30bf55d33e03ae2dfaf1e351f013e7b4ec727c9ed06841f1913"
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
