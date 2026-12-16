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
  version "0.5.1894-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1894-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "e1357e2473c4bd66b714460ef8d3ef49b13a186e26acdff0578c44846b80c2cd"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1894-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "204f36a80b8d82fdf8a46d8d70003ef55f411112489710293c3bc68085c31568"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1894-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "d701e4f7992f3e8dda65544dabf768438045f11e05a1ca93d19e03cf449a6ded"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1894-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "9302a2885282afae4c43cd8d30ac181204da5ba8321f947d641493229b03a046"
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
