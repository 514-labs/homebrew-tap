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
  version "0.5.1878-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1878-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "7b03063bb02481cd9c0a1893a343227d069f456e52060a25c4b4611e69370fae"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1878-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "3870d9cb577331ce8e98faabe9ecc892c40ceab1edec6cea25c5f62cf783bd64"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1878-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "06ebdb0de28ad33d70c097f3782649074b1d00cd1cb65c14d5a02ac7b2c207ca"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1878-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "00a4e9e27e341c0fc512d1e3c187bac7928d9e4f2ad773d5eec5999fde08aa56"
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
