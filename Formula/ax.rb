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
  version "0.5.1866-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1866-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "5256b10a27c8ec8e04b8a20e6b799ac37722c059b9700cc75af99e43e5eed82f"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1866-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "61851438daec1b806235b63648de896751f4077e29bd8a33bf7a90ef0ea2c742"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1866-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "8a34d76f5b064a504789da31e4cb57e731b25edc0bc1233672d158fcc4f2b15c"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1866-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "b8e0270fead21b16b0b221c47dd9709a07cf8d815f07bf7624312eaaf91bedef"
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
