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
  version "0.5.2047-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2047-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "d4949a33cbfccd5e726ebbfe108806a54f7fa133a79b4be5bffd46c529a7d794"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2047-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "b3c2e245839703987f0fd6a6003824fdedfda577d8551bcc6ae457b9c6dd4e2f"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2047-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "674830866c1f3fedd2ad5c00fbe1dbfa1d30c137c6935a9e84240836d3294368"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2047-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "795ec49faffbe951a3683a0fd2b0d4c15989fc91cb751771ebb68f11943c9e1f"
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
