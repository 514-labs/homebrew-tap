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
  version "0.5.1835-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1835-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "67c94b9f317a1a66837b62cef28064e4b8ee0f2a8197b393df08920a1f592525"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1835-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "99b8b1147c784a760a9784678615539a5f35c84546bb267019083d8a0288d1b2"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1835-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "9c10776086e94d646d2257ebd7eb48e9a524fb8712b57b20e5eea4e340f2cec5"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1835-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "3be39f35ea4800627055d1be21f434f85d596de2cc2ca753e127bbd3f038f15f"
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
