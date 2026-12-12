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
  version "0.5.1870-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1870-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "827692fb8dac8ed4f61e0311bbff8d8957feb8d3ffb8ffdf048e673cfcf4e8fa"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1870-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "7fbf314682685e6744b7122268acd8b547fb544e72f9bb8a1929771f041eada0"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1870-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "ff0f964b125f9239988289b9116173a40f80067254ffc49c1e0d9e04770ae176"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1870-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "dc9dfdc83df1140a8f5ba4d9aedd28ea6010b7d85b6289556af38531fa20051b"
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
