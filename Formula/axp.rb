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
  version "0.5.1819-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1819-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "3901f15e759b633bb327ab3ba0906c0154a0803382247abba626921d738fa803"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1819-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "60ba95a19a4fde07b5bca0ff95abae612bd4d636e8a53aefaadc659b0bf57e50"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1819-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "7e9067f5142f0f14dacdfd6ee706e04c098c0de9d9bef8449b464bd2a091eae3"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1819-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "166d803224b6092b555431b841438b743dcd8a81bd777e60e52e9ab623695b59"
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
