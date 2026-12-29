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
  version "0.5.2070-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2070-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "f0818de38a0c5969b105f80ad141215dc968682d6f661230187ead2eac8f4db9"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2070-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "1908c9fc510cce0d047ade4841f9769da26b5be8fa380e8fb7d90dbf3523abf5"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2070-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "9b527e4e340f1b4e4ab3580e4604c5f6eeafb058dcc26a4d0c12be3bdbed63f1"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2070-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "c0ff10bbd0e8fe09e9a13a32473c9662b24e7962e12ad8c51d7cb820cc65aac5"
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
