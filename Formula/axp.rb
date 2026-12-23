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
  version "0.5.1982-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1982-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "d79f765e02b1d07a2094636b639edf3c9b6f64ec9f8c09794eefed3d0bff33bf"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1982-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "6453bc2d6fe050508989bc4619b86e9f40b67d48e7cdc31e84aac614990cc62e"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1982-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "e1ee4a0d954fddd3efd029a8c645cafb985fb7860f88e6cff16e868bd560834c"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1982-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "3698b6f1a9d6c845c34f3eb787d16bb6f876a8f02375dccd53fcfdafe347e02d"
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
