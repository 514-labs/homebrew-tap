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
  version "0.5.1990-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1990-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "d37e3b0330f4942652ea7c0de1c4708942aaf015aef899a47ee51a11345dfd2d"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1990-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "ac5df61b6f55c4b3dfa231900a82ceadde01c7580bdec905e84b02b68f6dc7b1"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1990-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "87f915a8059b73d0898a342f5c3df261dcdbb6c8793055ce5b38f7209cddeb74"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1990-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "d5d6f008333662296e2d441e0fb781ef393177952e6b0dbb90a2c7ac26f96479"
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
