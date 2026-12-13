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
  version "0.5.1876-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1876-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "a7dada012f05ca37ee4c90e6f3639f5ee1cb9da09e86c50518c9bce904fd46a9"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1876-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "feb422e2cac7bb2b0eac390ccc9de6376fdd12261e0cdd3b9069417ea77213e6"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1876-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "e51cbc05fce72409c01484acfb76ffcab478fa229861516c0a29b4dbb65c4873"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1876-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "40d609f262b6ef8b72eb2d32c1d82e7be25b7a9fe0009193aae30e5bc2c7b663"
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
