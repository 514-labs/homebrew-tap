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
  version "0.5.1990-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1990-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "408a5aff8d07d1b35fab06afe8cff16c0de362fee017f39f4b81c4ba2e407e1f"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1990-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "f185eabad80c852958d2efb043fa7be02e91d04fca901886babd717483dacdb8"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1990-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "0a9814e9ebec11eee78ab9fd35375bf71d74e5c3ee9cc60c62761fd9cfb45b4c"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1990-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "033f330cb7c7cdfca8951e8be108fdeb8caeab1d4929a4c755fabe3d0120ed80"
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
