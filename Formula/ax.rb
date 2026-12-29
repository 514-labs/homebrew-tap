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
  version "0.5.2067-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2067-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "418fb52daa0f21ee5161e26a79496641ee0e2dadd46e91a08da2e8e02d0cd003"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2067-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "485967fe1bf72aef7718fade95e5ed75922ec9678790f45772113d0fa8995108"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2067-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "44ff380cd4ae61efee248f0e29efbdbf019581a73936c6cd444a693397524738"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2067-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "44252a34167f91a7e5679a1aad02486d90125ce1bab3ab301cf21000db7181d4"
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
