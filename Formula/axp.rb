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
  version "0.5.2046-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2046-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "aed62bd36c09bce8940125357a4382f276133b2fd27f5b60473db3dfac4f01c9"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2046-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "9c4d24f0c5c2522ac924798c6587bf29df6c519950be4f2f337d879c31cefb1c"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2046-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "7d17ba875aed1c68252a5466e51aacc09d224c66a6e222f9615797bca6bf2b7e"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2046-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "1d4197c2f125c943caa4d71dadc4c599fa612cdc388a19ee7c4e48733273d2e8"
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
