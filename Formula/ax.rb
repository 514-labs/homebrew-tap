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
  version "0.5.1808-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1808-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "0e60e26c9cf62c0b55016ef64cfad5060d704f3b6d2ced02bea847f0a526b978"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1808-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "3867cdaf2391c31dc8f2bf7272820ffb8d1297406a0d19b5eb7a6d5a292d6c74"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1808-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "dbdd46e602540f5a10197b6c3333e828e65184144607a86b57bc520319b5e5ff"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1808-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "c466334551f239fef06be4f72ebf5dba24a0f87d071d78d7c4fffdde64896d47"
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
