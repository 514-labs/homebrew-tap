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
  version "0.5.2080-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2080-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "52bd94e4100b58992a7fb6e391594ee2dbd0d59b445a9d1f41efc7dabe4e15b8"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2080-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "482ddbee63865815a3f024b9a4d30662933a534294aaa78c45002cb4fec3433a"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2080-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "80e65dae78db9cdfd5d67c23c9433e7f8a8da05f6c8ef725333064c57bded459"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2080-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "0a8589f7f10329bab913d35449f7aa3f5e600f615d9e98f0d9c7a877848a1d02"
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
