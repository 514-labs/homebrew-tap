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
  version "0.5.1958-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1958-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "5d23b3c12a664a2d33ba465db66f681b8fd1f8ad6166af56d825687337e18679"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1958-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "7f3c73008bcbdacc5acac6a15f294b0b4c715b018194e3352f1a17188707d17e"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1958-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "f65831b6ab9df2a25ed811515424b472b9ad4caecdae3e21449a42985c168889"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1958-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "f06e4fadd9a397b096cdece16a1bf0a33e49d29217a7e0f3508efc212d8fd6c8"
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
