# typed: false
# frozen_string_literal: true

# AUTO-GENERATED — do not edit by hand.
#
# Regenerated on every stable `ax` CLI release by the `publish-homebrew`
# job in 514-labs/axp's .github/workflows/release-cli.yml, via
# tooling/scripts/render-homebrew-formula.mjs. Hand edits are overwritten on
# the next release; change the generator instead.
class Ax < Formula
  desc "CLI for the 514 agent-experience platform"
  homepage "https://514.ax"
  version "0.5.1845-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1845-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "3df8eff21db1390adc0a0c757ae84d6b029f7ee56a6f9aa76e13d68a303bf43c"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1845-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "41670fe72db8e028feda013070184536eec80057ac6fb0b0562188ad8098e525"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1845-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "7ccff4cca2d38017416fe3d2ee8b40b4e7ce40503813f45d1463cb01c46ea423"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1845-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "b7aa2db3d53abff31bd9e8d9b68130114fd9c6ec179dabac93d9d9a727773112"
    end
  end

  def install
    # brew fetched (and sha256-verified) the per-arch archive
    # (`ax.tar.gz`), whose only member is the `ax` executable.
    bin.install "ax"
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
    # Keep the smoke test hermetic — `ax --version` otherwise pings the
    # update channel, which brew's test sandbox should not depend on.
    ENV["AXP_NO_UPDATE_CHECK"] = "1"
    assert_match version.to_s, shell_output("#{bin}/ax --version")
  end
end
