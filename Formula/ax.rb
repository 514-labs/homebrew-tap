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
  version "0.5.1883-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1883-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "d50327ceeaba50845d01a3f793a0cfc71a68c1a259b7102e5ccc1af80c635824"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1883-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "19f022f6c446a180e50b40ea81d1e08be8480d3dfce50a3a9fbb293ec551ca01"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1883-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "7bb63ea37bd642a5407c9b152e756be1d83ee8a20330ee11c62806c2b344a220"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1883-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "94b4b808ea07b4114e0a6db978038f444dbd84c6894f2e43ff8e889703bfe362"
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
