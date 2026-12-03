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
  version "0.5.1826-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1826-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "e9f39ca95d954eb79f30075e6fce8151e25544329c3c0625ce95f47c5cc88398"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1826-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "ba19de94cb84320040a33f6bf47cb68c66208dc79fb54ca2e52b58b979ef2deb"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1826-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "2a4e6ed59d1fc1f5f180e8fb799db9b61412bec594c9b4fc2d4cbb9a922dc785"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1826-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "536ac814a4ce395d1e4f78f91ef88292eb1990ce3ef5ad0103d312d90a1e87b8"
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
