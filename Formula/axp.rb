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
  version "0.5.2027-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2027-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "14c86ff360a2aaab2cf13941f243e7ea93c979616004869a22db3509b48c9f3f"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2027-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "7ca655572f80e1e1a7b846867dbc51c7c9abeec269a40a30f49fa33689cd7af3"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2027-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "832b1bf638fd51258a22132debcfc8242ad4821da9a5e15fb586065c00cadece"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2027-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "2e8e5d62c3f71024808de1f96a8f7f462d57cd66b334630c223dd19bf8a6ff11"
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
