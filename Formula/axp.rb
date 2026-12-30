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
  version "0.5.2074-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2074-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "059055ab198b0cd220bfabd86ec769bd856eeae8df0f75200403caf0563851a7"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2074-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "6a004f2dd72cc7a4b50472c28cb3e9ffed43f64d71ab8597b5658eb36931ce45"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2074-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "ef71e06fbb589f5298314153ec6f0945e17c5deaf1b44a978831e60e4cbf6086"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2074-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "62aa4f1f0881195b3b496f5537fdce492dae54c100b6f7fae6597dcfb431b60d"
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
