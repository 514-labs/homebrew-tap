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
  version "0.5.2052-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2052-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "bba6531e9142931e15d722128792ff8fb3e2d6b0c3b404e71d321d898d8893ed"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2052-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "39797628d7881d09524c48f7087e1d1268a5d273f5f225dad2521bddd60d6f15"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2052-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "6a3026f14411d97427b85da6f6735c46866722af0a43a57e8324ba3a42fdb83a"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2052-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "e1a8e67fbdd5eeeef26bf0afb6d9abc8e8402d7b709e404c5a0e9afb408b40ef"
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
