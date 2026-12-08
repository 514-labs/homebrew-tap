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
  version "0.5.1842-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1842-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "5f84909d7d97a489f328a597deb2a500e038e5c53f59c299dba9969658a6d824"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1842-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "0405dee1a5871a8cb56b06713f9f1ecd54e02d38a89223c464dd71f1e383ac98"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1842-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "321a93e06f7362cda16ef5d1cd935fb7b890cb095cff2e1a36e0c6ff02bcd0c1"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1842-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "e08237aaacc8f204cdb3b2f13022f9562f66edd97c5f86213e59ffe5ef253681"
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
