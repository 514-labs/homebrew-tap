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
  version "0.5.1812-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1812-rp/aarch64-apple-darwin/axp.tar.gz"
      sha256 "007af4f19499a4903dbf3e9ca1d98f91d8fee44f3c61a592da75a769d337cf60"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1812-rp/x86_64-apple-darwin/axp.tar.gz"
      sha256 "bfabcc6dc85276e2b3c49518a9424b06f5191e19bfb775a194fbd7588af38519"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1812-rp/aarch64-unknown-linux-gnu/axp.tar.gz"
      sha256 "f363266e4f3a9f89431e00bfa0fadb0485c7c12f84c974029c73a90b5eb5680b"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1812-rp/x86_64-unknown-linux-gnu/axp.tar.gz"
      sha256 "cf6a39062d7c2a974279f714a48e2d005012a0e1611d61614ba25dc75013df3c"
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
