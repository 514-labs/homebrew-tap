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
  version "0.5.2058-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2058-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "4592c6b2170a40b5c4fc39ea6c1ded6a329ee8f423aea714ce7d3e9862554c8b"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2058-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "406ffd1911734e19c0fc7a992d578904eb9abe5f1014504e521f652d79f41793"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2058-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "519bb1d0a2e1c9b73c63c964d1f95ca8de8b29db0293c33c85abe65dfbae71e1"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2058-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "d8cfd89f75f95cce36bd77c60143b7c28b6ea0b3e3e5b608ae2130d76cc41ff2"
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
