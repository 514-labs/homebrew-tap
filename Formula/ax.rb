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
  version "0.5.1929-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1929-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "97a375240ff803df416e85efc9663449cff649876e5b11326835ecfa0b9f63f1"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1929-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "66c55816767520719cb0ca7a0ac903111cf0b5fc5fb6ed12d7bc11025feae898"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1929-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "9e56604977ff1b4e0653c27292bf26e90c3f5100b1a899211adb1f54e103fd6f"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1929-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "72b9be8342478a177427ffb0b94726b08b706f9f5572076e8a9991dc744f184d"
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
