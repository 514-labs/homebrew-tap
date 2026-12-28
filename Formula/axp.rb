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
  version "0.5.2035-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2035-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "c3738f2f9ca4b9281770ed699d380e4adab6ae99b2cc655fad48c0da86f89947"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2035-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "cbb2af7ce0a7d735397862871210553641496aba53f98919001ea8a7bc807edf"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2035-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "89a0151a71914dffba14ee0623d67edcbe24b54ef4ad4b3d5a70ce75820592a4"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2035-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "5832bb3570684673cf61d9e518891a373b92e446928cc0f93baa8ae5d9e3a73d"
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
