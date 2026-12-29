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
  version "0.5.2063-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2063-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "38459f7817bcfe01c40b38f17993c78415ff9fde1bcf337e4d4440187db365a3"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2063-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "454e7f4ae8d3a4f5b1d8579abbf9e515b100097a2cc57a440304f30607f154c3"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2063-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "09a5cd96c49c952a524f9242917cce7999fdf9ac2a6b8f6fc7e2de5d608f73dc"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2063-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "17d804e21fd058ca5975bd21c1184e389511d81712c312211755b523b37f716b"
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
