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
  version "0.5.2021-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2021-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "fd349d074f3514da865299d8dacf5d9c3850822db14f85f8c7a21f7bc9aa2c9a"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2021-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "ca0054f9e8cfa6a117a42eb1b8573baea28c2cc5e58238a85d5e7d30bebdff57"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2021-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "cb9753876a9275f49a080f2ad373ba795c359ecb47995422eb45abb5c29cd85f"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2021-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "8f86bfbc07d94cbc26de1b81130443d7c5e1b9aa4854f4e512cb6d36128bf133"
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
