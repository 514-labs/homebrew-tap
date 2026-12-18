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
  version "0.5.1928-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1928-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "d537dd6c391dd11e292337d21ccc44e3d938f12b0dc34f511695355b8b3d4279"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1928-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "c6a92ed3b871dbdc45b7bdfed7645b4eb21830c6a670fef9aaa3a1114c280e70"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1928-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "73d2f9f99f9521b683e7c90b7cd6eb57e09e56cd8356482b51f220b687b22e00"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1928-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "d4367bb6e9711b7a8c663f1f0ff4ab0407d0f3a7ea14ae4e74508ee9079c2dfe"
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
