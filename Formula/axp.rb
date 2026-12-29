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
  version "0.5.2065-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2065-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "d29e08a85f4cf7526beafe47d0a7c50e4a62dd7b1b708581963491f50853efaa"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2065-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "f600ab96b527b1bab4210d206e48e98d49ffc1c34725236fd983b970315cdaa5"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2065-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "88bb3d99ce41fa02946658aa9a1319be135f348ffa3538fc1afbfb6317e7fdb3"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2065-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "0965687641505791c9b4fb52d30f73484d0dd6994ebdb0f34924bda4bd2d39d7"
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
