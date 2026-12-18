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
  version "0.5.1928-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1928-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "52bbfd3425e73991d9e851705483f1bd866bde12776d4599939ceff1b744da44"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1928-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "f6f2b595b95bc2e4d3bb63908c5123ff1b81e2ce5b7af231006ac1b9de5bc91e"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1928-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "71437d3f25452377e91f964f867ad078a0cf3ddf3ea9c134f5ef6efd042c4d0c"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1928-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "8d6a310b48f6c52ab9a0f904c8221514d672e390c586880375047f3a4ca50705"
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
