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
  version "0.5.1954-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1954-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "8b95381d1547059a4a5494ad2a7c3d95b1b170520a92a1cf5825b192b619eac7"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1954-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "a3d421b23c5ccc5689b8d91eb85e5f70e205ef8aced0b49a914014fd7655e0bb"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1954-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "d1e39b257acbc9288fc78eae4059f8762e10c361ba3807bf5064af56d61795a0"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1954-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "d8d65a985a0f7b40b6c0fa6badec0d514086e1e637dc1a66fdecdc01b008b851"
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
