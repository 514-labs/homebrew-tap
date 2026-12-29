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
  version "0.5.2060-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2060-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "6d9dc6e5d1a92ee2ffb5539fbdb551d4eebb0b53ffcd30b014d9f01827178474"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2060-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "af2ca122cb12d3362cc5dcf9398c6ad21daf69f5ca037f737a4398767b47bce3"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2060-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "6c8aafb517146562348aeec66b5343c5086b8dbb1a7c8dbd66f41024bf9e2a05"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2060-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "86a55b9b901bf81321cd3369786d63e5013da4a2d91f1a4cebc81f2491290eba"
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
