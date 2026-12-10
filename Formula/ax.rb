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
  version "0.5.1848-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1848-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "c203569eac54ad037a875f74eb99baec9817489849f9f3c19f580a628180ef80"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1848-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "93a68aa5811f8acdf8b5fe956aeb40d50d4025e6c0cfdbbc481413a267f76f0f"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1848-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "bad164a0dbd3df508fb5dae83772e22018a0504b86476d150d40825b9b3bb74d"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1848-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "c3712d117ba8695c0e6add8226401e95c6b5c44dc29be04e2a8566887177c36f"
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
