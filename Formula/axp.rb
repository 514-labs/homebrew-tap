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
  version "0.5.1818-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1818-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "b855b7440cd2ccc65ce137a0a6281da941be998c634e743648acdd4b837e9f8a"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1818-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "23e995cddc4f5c5ebcfee2448e968bd6f35ac3225dcd0b439f5189a26ec6f3af"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1818-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "d6215edc027c95ffefbe75209e7fece9604a69c6c66dde7dc7b8ea3df678ddab"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1818-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "752746c9f0f93a4769bdd44bd56d02e265b30cd69159fdb8734d8b8e7ac32757"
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
