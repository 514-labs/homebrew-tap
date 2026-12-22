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
  version "0.5.1957-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1957-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "e579908c6de30e2d352f3b04615c5893ec462ee32ff2cfb6559a023a562561a6"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1957-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "c3ca9a1fe2125ccd760a08f96bd9a1771ddab6b4011db626df3d337c45456465"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1957-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "cd6704cc614493d4f10d99e48a0f83870a3b59f2291c0b80622b66c322537afc"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1957-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "7b98e09b9484279dbb738edcd2c40f92302aa930c960d403e61f71e99748e4da"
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
