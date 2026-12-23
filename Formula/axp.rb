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
  version "0.5.1977-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1977-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "83a9f74911e3da8278fb1cdfc0ff543bba59b51b2a6b678e038f83ed0423f73d"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1977-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "915746c93a9ef27950e6771ad301f96f19999732994c9f989bb973d74d084440"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1977-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "aee0efd349ab7909a15378309e385746c9141e83b34e12888b7147f52ef30fd0"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1977-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "ea5dad752f7da2524bd86d1a8f692daa749e909dc75cc1ed6781275b6fd5fd9f"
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
