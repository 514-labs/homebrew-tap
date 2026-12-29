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
  version "0.5.2059-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2059-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "c543c7f0136d5759195197ef467bc9156b8631baaf4c1c145ec977134f3c8946"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2059-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "0d83a0f5fc486045656d812b14ac79598bdfbf1c45c761dec3dbe93b618df61c"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2059-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "6ff30c0c60af98e3595722bfdfea7f97fc5b5c1ff78c431cb6709b235cfbdd50"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2059-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "49543e2ab44fb81f26209a6605970650b406f5a8b3604e3b793d1221fcfa0538"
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
