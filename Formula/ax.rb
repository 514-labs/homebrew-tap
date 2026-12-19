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
  version "0.5.1942-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1942-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "25d2512959dc92a195b3b9463fe6bd8106701907afe75b223ea8172a9c298296"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1942-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "691b131a9f6294e5a31c3372553f058dcb200b68d0222502b8450d211068649c"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1942-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "99e6b31e601244e56c3268fca17c3869d208d891c8a5f308b3cc20ea6c7cfcc9"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1942-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "c58a6b9d97ca420316a1cdad4c0663b685ec5a69838400a81c44028d6254ef36"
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
