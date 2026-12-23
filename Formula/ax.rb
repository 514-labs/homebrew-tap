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
  version "0.5.1987-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1987-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "8f5e2ff2f82f0bd3242eafced91d3935cd348547df9b5b69143406dbed634e8f"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1987-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "88e707b5fc0b72758833678d367bd8db84f138336d4cf65d34b42d4fc3f24eee"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1987-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "5eae34769761262f1a85b1ecd9c01e7defea406dde770218d8f44d06f49dab0f"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1987-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "ebdbff47e076bd1ad9d102a1c17e0564d9da179da36bdee2819ebee167311f32"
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
