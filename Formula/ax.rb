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
  version "0.5.1888-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1888-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "468cdf478bd2d58610cd17e003488a48cdb178c514cceb7d848decd382398b3a"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1888-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "e0a445cd7eb206debbebe753010058bbc5c3a9b8758c5537c206a15b40fd71cd"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1888-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "825c2947a41252f18a41a8f3c1628eb274b920704a41fbb99e498f215ec6ee9e"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1888-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "d060e31f147c3a6ae003f45692ce8100ec62ab33a644f347bfbee9bf672ac7d7"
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
