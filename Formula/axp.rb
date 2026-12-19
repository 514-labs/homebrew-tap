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
  version "0.5.1944-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1944-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "3a44913a64414ca493acc384e3c8bd8b0b808862d0fe47167676cd4b55a3e011"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1944-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "a423dd1af46caba9dccce038581209f3fd16a8060ddf3dac9e2d331b431d0e7e"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1944-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "9ab52e0be4b4d05f6252b7aad04a736a13cf001bdf1151cfb0b92564138add57"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1944-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "b34fef76956a0e4fd9163f9d827f076db2ad627f5224a9eebcaa676f7e3d07f4"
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
