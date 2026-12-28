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
  version "0.5.2041-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2041-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "2232a988c984af6e9647420cbb68f7152e70e08bb46856cb8f8246f6ced1e16d"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2041-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "588b7e446a75a3a1b4d0d8a3dd41e89e3ff7c8f85903b1f2d6a55c131f8b5c44"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2041-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "a9e63c09252c35c9fd6d51b0147390686fd4d9f0e8cdc75e7c70643a7b289444"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2041-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "63fb0c695c6e38a52f569101023d680a8de99afbdf863a586c2584086f62a2e8"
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
