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
  version "0.5.1814-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1814-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "15dc07ba728445f09a7d6b3f4b8735416f8378abb609742d7e88425ac5cc8256"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1814-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "bd34053e339b54e3f8f75a0a9484331d866085f8b31011fd9a930ca42dee8c7f"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1814-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "82429ff0cb2773a309e2687bfe490bd999b4753a47d6056b7bcd88c70314b5b0"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1814-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "23f73b41bde5894d7cbb2bf77c19c9d03b11eb3e2d29073a4847f31c9e29305f"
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
