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
  version "0.5.1820-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1820-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "97e9d0c79e20111b149a3460c1abb79d668cc3f6c61a804e606e72c4062d4637"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1820-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "15e43cb15d1f99b67c27c78d8ee513165568bb5bcf2dd8265069a16d82681fd3"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1820-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "977fea166b996e5cc2e5438c786b9d8d66c25155898f9379e9d8f3034036fac5"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1820-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "5cecf400f62b7dd8ed044a6f83705b3eae48635c011ed4c60156bfd07c6fe84d"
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
