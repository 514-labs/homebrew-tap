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
  version "0.5.1830-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1830-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "37328c5fcffae9bde2b1a7eb2ec144df3ef4a9169660c627fd4472e22e7365b6"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1830-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "c592ceaee6bca659c863afdfa38381e26739761be26e07828563caa8fa026796"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1830-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "ac98e85fa9cd47972043c52bed7f5c94ac29bd14bdbd7a5b301cccbffeb34980"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1830-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "d67ac0dd8926ddc82826a843936c1f1c7b474a1784183a9211104a27f4287eda"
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
