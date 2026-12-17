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
  version "0.5.1909-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1909-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "692bded226a0ee6076969d209c93f5e3605d3afa98a3f7a7b9160ed61a1e1101"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1909-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "d65ed2e92c73e3de039385e4937a7fe49d49f247c296ba4d46fc413b3dce6461"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1909-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "3811d4fa1f40abad2189ea39e0e928519a86feebcf093d4742587d204b5033a0"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1909-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "22371bb3934e8c4f14629f47865a0beceb14430b9b74773fe1abab9ae71dfd10"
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
