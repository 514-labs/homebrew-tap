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
  version "0.5.2051-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2051-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "8246825c40fefdd2d0345292db0f95704ef22420395959d2c8acdad6c58f38ad"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2051-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "edca5a127f0ebdf761dc0960fa30a52f23f4abe3d141929a913d5cf6b6aaa77c"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2051-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "0b2269dc001748e21fba7eaaae21061f4d520da2fdcf07fdcc9a2395dc70af36"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2051-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "78ca1fb880b7d6eb0f60a4368d4f75afad8ac34402fe14eba643f6b7501b12ad"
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
