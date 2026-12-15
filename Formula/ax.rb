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
  version "0.5.1886-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1886-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "6d2960429264a854564edf47b7faef12ea49e9cec9470ae89d63a36f03ef54c2"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1886-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "2356f5a880c18e0bc28ccf0e6d48105836e58aeeee9e95e51dfc3223478dd936"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1886-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "ba63b713f6bd313272ed0ef88f99a7c00fa0ba8f5ae964cfbe7efd738df038c8"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1886-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "f9db9f5646c2699997583ab90bdfda974a5e5c73f4d29255b637dc1f0a376ef4"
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
