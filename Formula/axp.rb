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
  version "0.5.1979-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1979-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "14ee9d32f320057ef591377bfc30341ee6f06f4f764df235c9d80dd2733b5dd1"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1979-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "9f4226335d4df38f39c59d5239652326d039565ca4806d7fe50b9131030187ae"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1979-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "04c654edfa71b986fe4eea209569110b4bc20590726c5137b70b3108a5767442"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1979-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "b0f07e35b84f3bb842ceeac9b62bfd70ef32f2a8cb6dddcd79b6bdc6c822b965"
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
