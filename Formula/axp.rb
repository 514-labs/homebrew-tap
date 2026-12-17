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
  version "0.5.1923-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1923-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "8c77f9518231c879821a575c0d40a3994944f4b3df82f77e7872fa240b5d2adb"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1923-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "2c557a83ba8b8561b4aee634bddd6c38c87cf66e46aab02b3e0ab6bb24b22e69"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1923-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "1ae236f44d9196ad7464130b07a16967351c92a3a8a97bf09a9bccf6e6b96bf8"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1923-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "9475f7244cf1854db9460f98c3705205b8cef5a91e549ba29203d963e9241e23"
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
