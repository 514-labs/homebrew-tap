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
  version "0.5.2087-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2087-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "3f327e97602b9ad6aa841907a3bd692e62562a905a19936fd6da00a4dba493dd"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2087-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "56bfd91590894bf5910e208906af75cf6bccb1e0bbbabd6ea13fa4933330b50f"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2087-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "7f9ebbbf88abdcae6270d90b660fbe79a4ba67b4da79bd83ae97852888167339"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2087-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "a13c31dab607fb87546a7c05462e7aecbc75e6a2f23e042d51ca06cd225b913b"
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
