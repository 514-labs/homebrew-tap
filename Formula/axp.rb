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
  version "0.5.1831-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1831-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "db4ace7b0d44e018ed465b88f72342b9e08c6c07d8aedc0db3e21903d6dca99e"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1831-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "33d55d1f15a8b7a8b352a1ed021d009e3e6d10dbc326c14330abc50731cb9f59"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1831-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "516d2264d5dfd38c91155976d05d9392934eb5e3c49dfb99cb0a7707aa693fdf"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1831-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "0c4af1b08aff28a76b15617e40ca0ffa8e58e276f26bc9507e2f6e5169b341fc"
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
