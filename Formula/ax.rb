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
  version "0.5.2078-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2078-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "025c5671e9d0851d73380c3c020543eb185e7f2a9af9f698110bf050d25015ce"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2078-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "cfbc1a0e8274cece737c22bacfed7cee7f505f0f613a15f11039b420eaa3f480"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2078-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "2b2d40ba2a20bc3aa3e2d0d8700c4ef2d99c7a390e1e1cd5c445e75a6515afa0"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2078-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "149ea751cc781ffa25733b31127b1cb4affc822ec6205ece96b211b646e3b1db"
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
