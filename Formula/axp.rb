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
  version "0.5.2039-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2039-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "39fd2045876b1ddcc7919a4e61aa11fb609295d3debab051f1e664d5b3a9404f"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2039-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "1b0068c1eadea5e6b78719433f3b4c45ea92511a5115b62a1532f96c674cb134"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2039-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "63e0bc7b5b5f6bc372c6c84cd2c9d6b8affcb0b3028cd15a7709c1cd8b9736ba"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2039-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "d58918aebd1e8683f27ef7727b030e527bfbd18d28844031d256f20d86c8f82e"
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
