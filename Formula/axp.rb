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
  version "0.5.2057-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2057-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "a2d8ac5e3371e70bec783f64670cd1063a4cf0579fa84ce5b0db9abeea32032b"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2057-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "4de6385ab412860c657cfe51b7c8788c2e5ca886bcca4a32fb0e6b9cc5388096"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2057-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "55e388d0af616d1976ab88bc4d64133eeb25e194a119084ea3af8dfd18fc41a8"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2057-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "1b6eb9e72cec3ba9443a6c48c458365b8a49bcdf569825d0b207d86d91d6f9e3"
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
