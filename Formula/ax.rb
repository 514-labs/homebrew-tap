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
  version "0.5.1941-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1941-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "71d7e065ad4b4e8eac3b16f4596247169d8ca706463d44761e6403cdeeaa2cc1"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1941-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "efe1c15e4c9122399211e6eba24eda793c582894e91e9753bdcf75894ec8543d"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1941-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "2b0cbb3b07db6db3850a6b53c983e17d49ba2f86d5e5e8f64f154471f498c7c5"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1941-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "0393ff703b45507daa30555e22e571197d8400bf3852a710374f11b17c232e79"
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
