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
  version "0.5.1852-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1852-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "a73ed08ef0c5290b6b62414f91aa0580d0c545092b62005fed7340c3298126f7"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1852-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "169f0b7c862736d38e3022d3e6a133e9460208a097a41f60c1c5d5e6a36bc161"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1852-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "7dcacb94129cc8a273830bf676dc51908bb0d17f437bf73b882841adc7406e88"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1852-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "e4c73370abb9d22606cfff02930adf866ce2b010ffc8cc4c90626842e3461c32"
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
