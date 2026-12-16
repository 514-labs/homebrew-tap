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
  version "0.5.1899-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1899-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "6e2bd700f38c5b83879d5e4f3b2d0c8cfb1ab197764369fabbf07feeddacb443"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1899-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "c069d5377c850803f5c2ecd13dff5fe79a7e1e05a75476c826322c1c40fff52c"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1899-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "117b995347c6667bd97514afcc7d64b9ff19d39dc686bd6e314e3459f5633dfb"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1899-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "681fc23cbb36af5c56f343b04836ee75f07e107037f6bc59594fcc011cd7a1a2"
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
