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
  version "0.5.1984-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1984-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "e2b988d09085c156ebfc5f975f7fc5fac091ebb6e86e2f543af094e08a8cdc94"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1984-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "ac221b42687664cb37bd8203d7fd33e3329ef1d6cf5a9d61fba2156e5585e4fc"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1984-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "3abd82ba2c89222b689b275a76f0f595211cdb1d493778e766ddf85bb395678a"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1984-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "07580fa42ed680228e0da3147015495745bebbc85c201f7ded00deccf602cf84"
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
