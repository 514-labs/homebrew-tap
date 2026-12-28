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
  version "0.5.2040-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2040-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "f43531bcf09a72f5bda87c148ab97628c217f16050e83ac171c532281a6efe92"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2040-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "82f4ddea2ef97795aaa7ccd70cfccb567350ec38d7caf82fa589a0c7ae7fd8cd"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2040-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "336f9a2ca4a53db70feefd1c5740037857fd4fb3101c52edc61d62e2b9787035"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2040-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "c7377babd3341841face4bf3928ca37e02b7dedf86e34e555002b9dbca49f252"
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
