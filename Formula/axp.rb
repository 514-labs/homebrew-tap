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
  version "0.5.1856-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1856-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "9825da2c456a41ff82ff77df216caf6719d6db64af360a67d2a1ebc4bbad0572"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1856-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "986f85978636e945c8f4046691034110836987527a359d2333339dc5b8c027ea"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1856-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "0f808a5c09c2b21840e3654125a8a25b055ff44940ac4dc3bcfa6f9cc3d46619"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1856-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "51838aa5f9eb0afcc062bad62fef9d5fe7e84ab17872651af7184972fefbfda6"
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
