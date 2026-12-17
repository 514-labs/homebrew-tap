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
  version "0.5.1922-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1922-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "95cbadbd7925b26eadf45f6d8e4ed1a543b4f9747e94db16194164d2eff067c2"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1922-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "deb3729a37b7974545d3271b5dacb45c23877f69a9a6238dae182e78b4241a2e"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1922-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "d5dcceeda8090bcff287a93a2a275a8502670540f3181c108c622e392ff65c26"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1922-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "ce7aa7327fd521f03fe1162a1afb18a2295999ee635ec28b117d612349bcfe1b"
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
