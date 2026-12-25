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
  version "0.5.2012-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2012-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "07c9413a43bf84522d1c2f8de2631ef555c3646045b387f68d305ff4ab5af1c1"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2012-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "13e27275e44561010b7b8011dee808a4ef946d40ab0e6328fff2b70beb7b8e1d"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2012-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "67de31f0039c9c22448296a1b71be5b6adcc8ff2f619951875d6d3703057a5b6"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2012-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "e22bc5cf84b6684a24c744ee64a5f79a9bdc3f2e7197744d593fcc28a085fe76"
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
