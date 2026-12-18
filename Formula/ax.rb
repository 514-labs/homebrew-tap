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
  version "0.5.1936-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1936-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "c08d424fa1a2a97a2a469ed0f7894def6f1c0693fef9d25eae5f1c7166aa11ee"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1936-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "9be04eebfb49ed508e017fe20d1d64c3d9dddc5e407691ef13ed8f578075e4d0"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1936-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "15ab1cd5b160556601e3210a7ff412eb060f316dcac35273043d6fc579af39f8"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1936-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "2e11a8586861655f90382faebc537ce8634ef9817c65ec6e47f48debe40245b2"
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
