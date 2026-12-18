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
  version "0.5.1930-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1930-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "d671186eee322e827a7c8b97cc6e529a917f5c82803ba0c4d532a06b55c2488a"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1930-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "71526b747da061343185cdef3e6730b27177417c82287cf6e8d64ea33fee3e92"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1930-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "3d0f0d349bd26734391d7f1fea693df150087102f31b6f46f25188ba9d57d1a3"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1930-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "9a9f4a5f5b6ba5b572c47fadae41180bbe276fb6a28c9ba9b01c37ac7f6b1602"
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
