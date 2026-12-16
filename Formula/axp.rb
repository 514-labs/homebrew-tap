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
  version "0.5.1902-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1902-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "6a83eecf917caa8493eab389c5879e1202d53c903f3a9da8d022436bd34e9153"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1902-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "92e44ebc3ee88c0d1b77bd46efe6d3400d75527b952a2c3b325760918f262e36"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1902-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "e1695592f3fb67ab9075f3b4244456191d2b37315eba4fffcf83ce75e497bb5e"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1902-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "7bd8ca71c3b03e6af153a49f483695d1cf8c5f5cbe8eb5c4ea36be38a05f7e67"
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
