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
  version "0.5.2037-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2037-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "177acdc8d1305daf0b781ebb8adc1392dfcb73068d3012b9314155ed850b46aa"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2037-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "0fb4419b05c9c0d047ee427bf57d82802b46a519936b8c4db4a0861649047964"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2037-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "6bab94c76bbcf95e8bb4a2244fadd46f6f3ed4f319aa7389f7e4576c75631408"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2037-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "09aed35132d1b3eba23512128332e88124d75a8919eba4bf368e318e5043e40c"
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
