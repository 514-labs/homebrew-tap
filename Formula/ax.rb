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
  version "0.5.1857-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1857-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "4a9f37f320701820967f85468cf9db2cf111a97cb8e5a09d51242cad72c93e0b"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1857-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "4c9e59715a6aa675d2daff0ef91ef0b8d1c14fe305b3c66b7a8a68e6aba1c8bc"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1857-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "626105f10e9f0d332645a88f0a9fd0f73b7ae83e4ed1a0e7535191ce40f9c51b"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1857-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "028ad20701e9343734a1a20cd9025fff817cb155568fcc4064a0ecb030c7e402"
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
