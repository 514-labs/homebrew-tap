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
  version "0.5.2055-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2055-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "cac28fa617de87b7e4a6ed9e828b668eafd905948e7063e2fece88a0a76a79d4"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2055-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "c4a5d62a69791954964a8e36811d5c21d013abc636f22df20c979ac0040f028b"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2055-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "17f8453287d23730eda55fd87f8a6b3e1ed5493ec36d7c2f390f9813af55c737"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2055-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "3ca2d8be57cffb56ca9b68e8337e08891c8fe6c9050cef528de9ac394cc2ecae"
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
