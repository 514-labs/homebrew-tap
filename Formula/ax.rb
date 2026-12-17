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
  version "0.5.1917-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1917-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "fab6881032c589e77247644eb3bf28cad52e65fefd6687b20df2ed8c7572c517"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1917-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "264991954c4f9da6d7d2902b254b31844ed15bd3567c64329a35aad04411c5e9"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1917-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "24d515041d88e1e44b029c4e8917fa86e013c3fd13fd4460c4388a48fd13ceaa"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1917-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "8186bef24700b9bf6f8c160b0db17d41afd9b40d594dcdd85d4039834c7bd5ce"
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
