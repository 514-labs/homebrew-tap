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
  version "0.5.1925-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1925-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "bc0b2abff52ada0ac7c70386e1c39ecb1f52edd3f6ff003ac5dca4ebd1816533"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1925-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "0bec7cf271dd5efc7089f7dc140e26203dba1d699fad408d5fe8bc9345faa579"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1925-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "4ebdefe63dcc4da952c11d308b47939d698dbc22efb8d80f050ab1e11d895e7b"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1925-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "57bf44ac87ca3e85106b856015cc2305206daef0f6e3426fe7b2f8030069c19e"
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
