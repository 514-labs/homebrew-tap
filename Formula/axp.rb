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
  version "0.5.1966-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1966-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "fc894fa16f8de00b2317d35ffa1d988fdf737cf4c27171d5b34e47f16b94826c"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1966-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "3e8a1b7c87a97c68edb4dbe6585d087c38c0eea25f667070ba005df1ccf9a5de"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1966-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "b99bc1462c2bed1ac70e832fe1e6b52d75ebf9b52a3e82f0be8b2ccae62730cf"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1966-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "7ad3843fc5cf921049ca1e3b7dec6d94cae96cb3dcfea55279a3767e92ef16b0"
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
