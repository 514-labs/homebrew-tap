# typed: false
# frozen_string_literal: true

# AUTO-GENERATED — do not edit by hand.
#
# Regenerated on every stable `ax` CLI release by the `publish-homebrew`
# job in 514-labs/axp's .github/workflows/release-cli.yml, via
# tooling/scripts/render-homebrew-formula.mjs. Hand edits are overwritten on
# the next release; change the generator instead.
class Ax < Formula
  desc "CLI for the 514 agent-experience platform"
  homepage "https://514.ax"
  version "0.5.1818-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1818-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "c02283dcd9015fe0cd6bfa69985913718ec3ec664f9336c70d7d6037a3ccc0e1"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1818-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "fd17e924dc844de4ca28cf1d1af3940a6f5a760b934bd0a90ed9c652852b2aed"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1818-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "a297d85497206cfecb075e0372c2c473a6317089e315fd5053ffb5897a97954e"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1818-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "1e466ca2f85e901e7fb3ab22f46853cc6503aea69ba788467bd9e34186b7814b"
    end
  end

  def install
    # brew fetched (and sha256-verified) the per-arch archive
    # (`ax.tar.gz`), whose only member is the `ax` executable.
    bin.install "ax"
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
    # Keep the smoke test hermetic — `ax --version` otherwise pings the
    # update channel, which brew's test sandbox should not depend on.
    ENV["AXP_NO_UPDATE_CHECK"] = "1"
    assert_match version.to_s, shell_output("#{bin}/ax --version")
  end
end
