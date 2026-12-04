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
  version "0.5.1832-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1832-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "00531180584c0b1ea1e1b0b6e5bf201699418347bc84acdc5c1865b8c2839859"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1832-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "cc3c6b30513fff924e4d24006efc08ecdad0a4741a987e288600d23fcec6c43f"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1832-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "68c47f614573ae4714be103fabf1b7c1487fa9dfd148135c093051d123b50a07"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1832-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "a827a6162040cea8234fababcae05b7a836c9e2411ba14a331b7af158684f9a4"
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
