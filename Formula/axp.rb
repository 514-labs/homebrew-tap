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
  version "0.5.2010-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2010-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "da901064292ada578568288597001c47ac9fa56fd031ff8391a51fbcf1df5c32"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2010-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "e4ee7e7bc6dd16301354bd14873866933bd707cfb04e57fddae1e8b2139beb65"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2010-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "0eb5cf5a786842376496459c343f13ccdf9d31edc163be7f96c7f2eaaed76bc0"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2010-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "a17bba62b00a3c282f743b82690631b13f5da229bb4daadf88e161eee7ecdcfe"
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
