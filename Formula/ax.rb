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
  version "0.5.1895-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1895-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "381385999ba7a12a1e9fd49ff87114bce370d7da88cb5d4ec697b4f88082868a"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1895-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "9d98891f458f01825d3297c3b0809dc16b53bf4df9812a9f4ffd72b616863562"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1895-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "a62d247d77f9178f9422d320868d6810899ef4d0f1ce0280a8e263649efe9c8f"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1895-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "0fb67ea50ffbd07fbf6aa7135304a001157312c68ab3b8a4f22ddb067c621e38"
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
