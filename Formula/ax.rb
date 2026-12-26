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
  version "0.5.2024-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2024-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "d68e308f9b75f5999abe0350fc54f9fe0b11ed39ccfa5843c6c57b9947d58cf1"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2024-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "3d6a85b54ac0c1e6574215949f7e1f70f4a38d2a9aa56a90f7569a92be17631d"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2024-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "7947874887255c2d0baa73665bc9f7a703035794e4f6bcf6b09118fbda3978b7"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2024-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "27fb75b32bfbf7e9aed5bf6b078c09b2214b4255147c063397402bfcd08d3f5e"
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
