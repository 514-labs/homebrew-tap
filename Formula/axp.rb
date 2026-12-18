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
  version "0.5.1930-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1930-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "12b95ff43cf35c64700f758bf641c72be7a0d42c44546260fd3adebf1f070604"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1930-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "7012a9ed88020193d3d3dd403a64677ff20df7cba01edf7a14abba0c0bc344cc"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1930-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "df78be9a1ba27074f16f86276ca25447c9b490d7fe33f661959d4696c8269d2e"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1930-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "116f4089b5d1f41a40653a7ddc36f6269b3da45451616a0a073c556474d128a7"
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
