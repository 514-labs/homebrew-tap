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
  version "0.5.2025-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2025-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "64c8d83dd7f059fcbdddeff8c90e52c2871a67e22dfdacc5210033bf55e25f30"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2025-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "47a8487d9ee3247c4b37c9a872fef5a952588dbd91434027188d72ce64f30260"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2025-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "bc02a77810b341ea3f7ef8c27b3605191aef1add13dee254f11f5ad1b9600c4d"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2025-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "7aba15a3bfccf70f9bd08ae4bb65906971bc722391826dcf5ce6f74905ce5c81"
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
