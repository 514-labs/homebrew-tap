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
  version "0.5.1855-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1855-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "76fee507f121d5fe0f0c18f3e47a8d35e3dbd1a50fd0a75572ef879c22f7300f"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1855-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "73223462a6c9b6d5b42a41a02304631436f4eba5ec4f6e75e807e67a96684d64"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1855-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "fa9643ff7f55565062f65aff7786e26f9055ec4197308f2980d00636c3cf24c9"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1855-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "ba9ffd67417bf7b86c1c9d841485e11ffe43b141757d23bdbee1142ccc8c3f73"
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
