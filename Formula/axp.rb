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
  version "0.5.1943-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1943-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "b07a02bbee530ae400266584865201200c29ecc02f92fa94a16d94d39bf74677"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1943-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "a1ff0d6523a2ca1ea882fc5ac537176c2663935637850f84c7432b540520cf4b"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1943-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "a32bd0f5df99847f28d7e2bb41fa9bb40bb9036df8c5b438417df68560b2ba82"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1943-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "d58468d580d2cc3220df5f8bf0335fda9dba20df7fa9a71a5ca561be3b63f955"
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
