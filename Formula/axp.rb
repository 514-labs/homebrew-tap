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
  version "0.5.1848-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1848-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "72763fe8dacd653469d380dccecc59057bcd4b847052c251297c8a801b0aa811"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1848-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "f5f1ab6ac7cd0bfb3080da46ad61c112c274b6f3eba1d3f9a5c37d886a89dac6"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1848-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "6ae3ac251575d38be86d2bbb46765fa0fcc09fbac3bd84c5189609f3b28ca488"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1848-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "cb55c8ea798e17bab987c048fe6c60378b63665b05fdf2a6061f74a40f2059b6"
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
