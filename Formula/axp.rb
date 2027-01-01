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
  version "0.5.2080-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2080-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "8b46797e26ac027748dbcf21a66f849d6659e9d2ba3858380c132580ade125d1"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2080-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "41e7c262600d23c9ab4e745183abfd086bdb903487d43399851e067cbee663b5"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2080-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "f37686a62d6945504a2379ee8495c521316d0fda583ea700459a5ffc66c3abd6"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2080-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "033cd2c7cf6e7146653a5a4938f16186d68b2450fa0e3631b641941a3b61f3af"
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
