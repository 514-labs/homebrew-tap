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
  version "0.5.1850-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1850-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "4d98a266a519f0f5c10ad8a70798aa59f3dc62121701d0d796ee2bcac1461add"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1850-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "9c174c81f5412fa1ca1a6cd644c25d32ba50422bbef5f38be1020d41f92770d1"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1850-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "58f82f2277243bf60dc93264106f1e78f2248ea9d75efcf05d7847ebe7834a7b"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1850-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "dad44d5c16ab98985d0752c31fa39b044ab9fe734ec5c0c7481a3de9730fbdda"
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
