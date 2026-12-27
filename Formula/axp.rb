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
  version "0.5.2030-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2030-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "6e850e4f148dea5a544815c6d3e769a55270e564f336a577a57ce09659fce2b9"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2030-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "af9ffa7bcf6a5c25776edfc77a24466d01c92113dd9299961b5e05bf0395821b"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2030-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "9481379ac86a83933e83aa19b182378c3517ba221d8b3d076973ee7ea8910044"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2030-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "e5b404a20c51411e8a2e6ef8d0c2cafe6e0bc7549bb3997bb87373c68dd2d14f"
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
