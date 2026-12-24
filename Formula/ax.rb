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
  version "0.5.2006-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2006-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "068247ab084d639fa1f2a012ad082a04c5622bc16375e9a45d06b3a4c5444b0b"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2006-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "fe29ae35a1883018c1655d94292209d78b606503f4665a434b70e87b0727f05e"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2006-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "0a0ebfc2512ca6e8117e8f20e7d17bb2683819edbcbc82e1bbb24dd8ac4854f3"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2006-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "a3720d9d0dd9498b4c95651d2e8993baffa43c1336539167e118588865f11865"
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
