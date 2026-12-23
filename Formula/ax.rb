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
  version "0.5.1975-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1975-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "378bb97f6bce449266bc3a16dfcbf16d3b5341c4a8e67d68fbd576c816af5224"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1975-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "38478b619a59c72bebadc0e37db74eee4f2c85b9d8ac450388117daf869edc6d"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1975-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "bc4a63ff0336c4ed672d9f227a25367bd5a57fb4c19409ace49478f326ee351e"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1975-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "7761e6ba09183388d10189c22d1696b13f0dbab3ffde4867bd3d30b075acb8df"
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
