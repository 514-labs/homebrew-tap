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
  version "0.5.2011-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2011-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "fd036d3a15fa3bc420d9e31a0bbcf9311998b32abc50d793b58488165c73aebe"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2011-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "d04f0b910c5ed38e199a97328ccbfa86d8b370cac16c0ce80dd2a0c6ddf5492f"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2011-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "b7dc82993a3ef3308a4352919d68de8289d44f04593d458b4a5447b445505b87"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2011-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "6bf98bd29a32f757c2f7cecd156fd8976a567ea6c13f11a14653c575cc35d21c"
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
