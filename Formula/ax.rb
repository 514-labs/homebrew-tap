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
  version "0.5.2028-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2028-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "1a2b2f01ee0115d894d4cddd4387a222ec90158b4a0df3a9b2d898df24ac7fbf"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2028-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "3c845dcda138fcc4fb54a716b817e0b649ea40c01a7ecadd1d7fc9eec5700bb9"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2028-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "c7f57582a381f4b227e4cc5c28aa925e7ecba65e2df3140da58b7f7954e0a3a4"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2028-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "8e33f6ecada1e8a809e473c1a723cad614950c9a5a85530da58d93fe7a100a86"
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
