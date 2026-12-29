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
  version "0.5.2064-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2064-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "8a3fac71f94267e7a41ee3c3618859fbffe0bcab194c8c148a646ee56c1ad66d"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2064-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "c4a0224aa278b7e152f052b6135a0009b313d979725273866c3045bd3ea97551"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2064-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "ecdda3e56f9897d69bd814a4ae370325eb81392002ad719e4074f7534208c030"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2064-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "f22cfb478a93b9af22f977fec300e1cc2ce06ba33c7de2cd20e6363dccb07c9f"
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
