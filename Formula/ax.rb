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
  version "0.5.1932-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1932-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "1bc1569190ad1f058bb54e87aaf9e573d1f4746322a69817a550b4ed178662e9"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1932-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "9797b8f24e47f60ae9b737e5d29d71f6b751df4392c68f550596667a1a387146"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1932-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "f83dc3087edc0601e4217ef96e4bb07eb5c5c223e375c03ca41c3a9f00fba036"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1932-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "4ceca4122d861a36842d2b5beca2ea9fb0f72023424a1526cc75375be7fa0ed5"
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
