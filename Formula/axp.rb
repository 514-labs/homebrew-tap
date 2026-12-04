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
  version "0.5.1833-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1833-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "ee7b0012399adc6461d0dabe5c4cdd04ae4b9941f5ee78dac90c8b1e0ac8553d"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1833-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "7bc7aaedf2da966c6feadbd7954563eaaff364a459519b2107b0eb58fe057e2a"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1833-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "5da84c5ddeb51c6a0545ed39eb8d21c5991a2475fdb7f801deea4475254564cf"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1833-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "b5943618f0b8698c00a6afcb3ed17da8eb7186579f6382cb3088081d667938bf"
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
