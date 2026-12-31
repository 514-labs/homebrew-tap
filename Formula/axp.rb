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
  version "0.5.2079-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2079-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "8d88a388d75612285166f562f98d81b3cb9c93ff39159612e169c5b0b61babbb"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2079-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "b6827faf5a29228541b2f119c7233c61837f23b577ce00b0ca116438fa0f38b8"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2079-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "90c7def2972814c4cc42d36976f4e5c74113f3e6b9dd1ce0c3beea9befad2bf2"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2079-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "600d79073d587d62a023da2d44b58f02d8b92c99cb135439a9fa8be9c27781b1"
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
