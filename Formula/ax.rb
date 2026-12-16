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
  version "0.5.1901-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1901-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "5c6ba7f253c2c1f27a30c3799146eeada195d8b878e5c541870e33ae9be3d4bb"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1901-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "5d4cdcbf1db852e6a3a89be20ec9af0ad1c17eaff07dfce00f0327204b102c2b"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1901-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "75225e1665326d30c9d69e33825a807a5ac4bf69e5cbe475392a499156913f45"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1901-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "7ab10ffd51b4880093bb5a3a0ed2e1a33325326a414af812f4c10a9c7e225d42"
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
