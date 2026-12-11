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
  version "0.5.1859-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1859-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "46804144f0e7600731ad66fdd150f0b28598a3f83756f87f8dbd71d58bddc161"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1859-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "b199031ca4214184d3f0814c59b55fe2d5ca9c71bf02c70bd27b6fc43db63095"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1859-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "8d537230878fdc39d3e4accda55922a4eb829f0786b4e0c4ed4cdb8e6644023b"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1859-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "52c425195bf4ca483fed9647d34d9057670ea12916becf0b4680991937859bf6"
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
