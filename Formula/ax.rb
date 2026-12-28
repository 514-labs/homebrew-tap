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
  version "0.5.2034-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2034-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "efaf505fafa00df1257e6a07f5af3bec62b1d216498cd5efcca9177ee25389cd"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2034-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "e12c4b481a22e242a38c2c0b70a3ec99724cabe90334274259491cac16d37995"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2034-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "50ec7efee777e61dcbda713cbc099d41964b0dd2e6165ca860fce7b24d93e541"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2034-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "b630df72b295121cda67d954ba652e7f6585f17f52e7915fa0c6a752f5639469"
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
