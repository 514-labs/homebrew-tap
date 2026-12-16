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
  version "0.5.1905-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1905-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "635913b116f10180ef724a5fae17a37e3d25895c552b7e17802e5318b6c05b0e"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1905-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "de4c4f8545d1e58b3833dd4b5f6c4b8987550f81a76c6b29cca1ab23d46f3637"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1905-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "94a195ab363e746bd727c9bd0fb4d1afdf96df3269bcfb2b6b0f794371f6a9a3"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1905-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "84185f41e77ea57233400e6cf7189cfc42686a4cccc9362368715c5abd14934e"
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
