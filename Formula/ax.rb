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
  version "0.5.2000-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2000-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "ccad116a25d0c5076d2d934835a88941e6f06a8e4607960c3076e74040e75960"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2000-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "9ee3d3122cfd764fe38e276d27aebcf8d6165ddcf8ac3f7d9b79744214da9af1"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2000-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "a2dd1ae2cb97e4aac860e84353fa2cc384d6c0a54cad98504dba16530ef2c448"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2000-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "f3c149f3a10ffef446888270ae195647fe9b771decd06bf372a464f2a3c61d9e"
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
