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
  version "0.5.1947-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1947-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "c1f23cbdf776f113d6e5a8d8ddb2b39c5a94fab0ce9bf426d546ce6f56a1a243"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1947-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "f30b64d8add4f9a55d5c349c01296746e16a2be2d4dfc8f80ece7d33790019c3"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1947-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "008ce5b19f8e7e0dfeafb64e785478c83e3362bd503a134da2878f6740b645ac"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1947-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "ff8a0e4f434db36342ba62509c1e6babfa3c2bc705ea178c9c738b290e223a0f"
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
