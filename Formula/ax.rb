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
  version "0.5.1997-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1997-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "5266bb00ccb912bde996c858df6596792405b3aeba2ba7cc3ad4719ae90a4c50"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1997-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "30c9652a8372405448df863f275035f1e6fce1dd9091858659a0155005370cc8"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1997-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "069a8f42e76ef155017b6bb50da0b85f60a76377f8103a16d5769328467ec387"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1997-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "0e26bb42f233a273ef11b9e012498cf9694bc961e38253b59ae889cdee98476c"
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
