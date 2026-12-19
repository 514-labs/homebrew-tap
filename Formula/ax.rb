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
  version "0.5.1945-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1945-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "526a147600aebc67b975e4f0126628879e99aeb79ec14659f9f41a175fc7fb68"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1945-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "810794b3f29be1cb48d7006b675eafffd10e1a016b49f1195787bbcdeed136bf"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1945-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "5d89d8276b70bbc5e049dbe0bdedb6a8f3274b3fae2015fba365015ccb306266"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1945-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "e5ed95dd57b722c0bcda8cf958f04a0e78b7d5788407b482ecafb482e9018fcf"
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
