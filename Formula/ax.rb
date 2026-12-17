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
  version "0.5.1915-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1915-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "02d58b59502b33337fe745e416f180283f3bd2b45453a46091a54d8d6e54cf2a"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1915-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "c7521052efad7dfca569dd413d3b914d4e537eeac688097a0876d89e37523b53"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1915-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "b2226f27a661db1321b9d3bc51b91a908e798f746e6d1755dae6d7cb13f95890"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1915-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "36e46eb4aa98eaf79664e6469cd42e4c985594d2aa722f847242975fe8f721ce"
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
