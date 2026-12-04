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
  version "0.5.1832-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1832-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "5995cfa1c59dfc5d0cdc84d858eed29f881966cf8041b1233a5691b82d9aca91"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1832-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "ade086cf22f595f21c235dc76fc02646daef5377f9deb93a3a0ab82c2ea62c5f"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1832-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "aac795bb49c0a5373d93d67977c6f5aa6a57424cf36c66393e48a83aa7707290"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1832-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "ff67e6878d6a6368d4b61bced9011c016be56983ce05da7f93c7edff6e6bd5cc"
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
