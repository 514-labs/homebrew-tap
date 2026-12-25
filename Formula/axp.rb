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
  version "0.5.2019-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2019-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "aaeb27bd89f6bc47a2b5141a7540091acd2236f0dff76c2cee14f2066ecfca16"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2019-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "543c6c386cbaf182bde851aa82e1da5ff592d110580ee5211921929ea58acf86"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2019-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "8d2ddef09f551703e2644284af00be93dc59996dc1d4cf786f6db8a3e753cbb7"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2019-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "f4d245688b1c086ab4b935ecde9985e55ccf11327d5635a71a13ac87c92f9b0d"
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
