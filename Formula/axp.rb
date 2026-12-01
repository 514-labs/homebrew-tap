# typed: false
# frozen_string_literal: true

# AUTO-GENERATED — do not edit by hand.
#
# Regenerated on every stable `axp` CLI release by the `publish-homebrew`
# job in 514-labs/axp's .github/workflows/release-cli.yml, via
# tooling/scripts/render-homebrew-formula.mjs. Hand edits are overwritten on
# the next release; change the generator instead.
#
# ENG-3612 deprecation window: `axp` is the old name for the `ax` CLI. This
# installs a byte-identical binary that prints a deprecation warning on every
# invocation; switch to `brew install 514-labs/tap/ax`.
class Axp < Formula
  desc "CLI for the 514 agent-experience platform"
  homepage "https://514.ax"
  version "0.5.1816-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1816-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "92baf8da387a8d0c20d3ed2f80881131c26a785e5f317df5552a036e8560e257"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1816-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "47cccb747c2af873d9f32b99cd2cb06457ff972121d1d1e8fa54b436769b667c"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1816-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "ef548d2472eff2e1ae79e17aabe0cca5e7d3eb3155a4e0556f3f269519b91fc7"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1816-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "65ff18a50696b75b615a9f27828fb8e4ea2a43a3deb3a20fdb1b0b49728a5590"
    end
  end

  def install
    # brew fetched (and sha256-verified) the per-arch archive
    # (`axp.tar.gz`), whose only member is the `axp` executable.
    bin.install "axp"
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
    # Keep the smoke test hermetic — `axp --version` otherwise pings the
    # update channel, which brew's test sandbox should not depend on.
    ENV["AXP_NO_UPDATE_CHECK"] = "1"
    assert_match version.to_s, shell_output("#{bin}/axp --version")
  end
end
