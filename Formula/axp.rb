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
  version "0.5.1836-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1836-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "09912a76b662b74dc3e03acd87da0445bd7c30b00b1502d09a305a559d6a11d5"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1836-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "aa1b2e0e74020333581588297b7e53c1cb40a0cc21866107b1c10aaf03199034"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1836-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "28efed1481991e2b271be5fb56fee459695e66f61c9408f599cc3e298d733f96"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1836-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "be5449462faa88f6e715749b45edc96a7c6ba3be7b162be1af0650eb2dbb6cb5"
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
