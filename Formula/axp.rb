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
  version "0.5.1936-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1936-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "4966a6e22a006154a2bb5a48a332781d32ab7d92559f22cf3099f9d7e7d3df64"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1936-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "9f66e36a583c17986decd38d485bf903abe6f8233da0a415965635e4b7244e53"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1936-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "c22bbf886315bbe0f00c13180fdb550baab0a0bd211d4548dc25e29f87218ecd"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1936-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "494c656690dc5e6a6d9163341ae6d560fb4f1fa082437b6eaf192d66f30a6c1c"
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
