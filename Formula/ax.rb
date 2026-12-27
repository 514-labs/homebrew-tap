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
  version "0.5.2032-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.2032-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "db7ca97594a2c5907c938c08f18081f42504e81692ce8a598af998a383fe53a1"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2032-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "e99474e583712f26d3cd8005e44518367345e1d5c94e678409cb79dd3d813ee7"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.2032-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "f9472da3db45016eec38f3f9da3a33460919df9e7643c4f6527418b500ebae59"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.2032-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "e9950af8ff9f2760e65171d1d1f3fbe744a7cfa8789a23e681551598eb2a1b2d"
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
