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
  version "0.5.2005-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2005-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "542329fe24748083a63cd5f695c3e276c5a08741f7c0021d2c9272cd83c6ed87"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2005-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "40a3bdf1e68ee1dba72745d49cff87d4fc068221dfd44be8e996fb1b52f0c2a9"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2005-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "10dd63d6ee873964215c1691824bab2f550a934352d027403500b1cdd4733c65"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2005-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "54cfdb5d3100eb7d205a18bb3b08f89f0f5c63edb5217528fc9f569e2db908f3"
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
