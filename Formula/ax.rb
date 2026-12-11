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
  version "0.5.1859-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1859-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "bfd7d8fa2f8f7823720d6b49bab0468438953d9b11345c3a594dfdb6c78718b9"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1859-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "b8efff6d048a872310066ffdcbee004a94b99846461d24a88a1d67be4c1f5eff"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1859-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "873751f768375a1266f0f52fb9a6161a765fc5ab65b303163e9e4ec6eb1f000a"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1859-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "0dbcd68629b643b4ba58ef63f7c00fcf3e76bf04eec116006104220a955350da"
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
