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
  version "0.5.2029-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2029-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "03a4e6b74291afa535cb7022d3363245dd4b1769a62067aa6e4f770053d49a1a"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2029-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "47b2b00000b07fb31fb47800879c085738374896bed505f417198b9af5866691"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2029-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "79a1ac2767d4eaff3d3851f02d82972549a0a1de82a5c17ec190bfef2f4b5090"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2029-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "3b20551b9941be9ed331275416463c8d298c67cd281eef37160a7a8086b6b24f"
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
