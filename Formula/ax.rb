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
  version "0.5.1810-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1810-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "9787465c28a6f55384fba0242cb920e79c3e7ce43b679febc8f892fadf905008"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1810-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "830947ec75cc7f80b1716a7ac8f58265e8f8e09401c3363f4773278348ad4c92"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1810-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "5245ce3dcae969f9f57d79c5957f0662a6860ee64ef4ec0036e09db7341e3114"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1810-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "bc099eb080c08ddf2b274f561788fc67f7a1efb761075190259b47853b1e9783"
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
