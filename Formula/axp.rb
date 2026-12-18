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
  version "0.5.1938-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1938-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "47ffe9a5c214a430e0a37c00aa4d454cb54ab5eeaf3f83f971c3c8cfa7b3dbbc"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1938-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "46d7b09ecadb78f58e3a57c39cbaf33b8ea36c325513be5f967b0b758fee5f5b"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1938-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "1a79121b68e57b31828f4ed4b34901edb1ddb928eee1b3067e500f2e4207bd9f"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1938-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "6979cbf7b875a877bce3a44b01099bcc776637e0809761fb649f55e3538c5569"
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
