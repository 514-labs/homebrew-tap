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
  version "0.5.1889-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1889-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "1e926646087ee94c7e5543a541392715e327c649596f2e919107da4f3d758d45"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1889-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "909f11d3c07ce8a11fec25c5289e51b7687b70a012f547e942dc4b8c4b118a4a"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1889-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "caffbaf9131a3d271b7deb1e8089e336e8365fc27d7bb5475bfffe00658917a4"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1889-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "c94ed7d872329803a2458f8051023ebe65f16445fc26a6c3c73ccee295b8af5b"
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
