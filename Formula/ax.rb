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
  version "0.5.1811-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1811-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "5dfd1951bbbfd77f3311c5fc89fe6005d52da4b290dbd4899d1bb9d7279f0e79"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1811-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "f34e88eb2c9c4e9c7253700a97f2248b5cad8e875946d1bd5d4b008dcbc593a3"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1811-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "e11c415bbdfa425077ea5d6a53b408f087eb53ba7bb180bf7079739b2bd3a196"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1811-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "2d6ca2fd369a14c892bef7965b454973879b26a32d11589f8a246c2d7ef358f1"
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
