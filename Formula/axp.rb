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
  version "0.5.1934-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1934-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "e7326a2af3b25a4591f063dc2ff2ceb9fb833a437e1d354b69e85f12626c18ab"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1934-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "2ce90163d49a5586682108f9190118c1ba51009223fee8928342968469ab8473"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1934-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "eaa3397582d106710ef57b5df2e3321a38df88b7b282202ee73b7af13f459796"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1934-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "5beb483453c4d1a3b2d960e643d4833953477a67c4dda2f71d345e2a6f675c85"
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
