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
  version "0.5.1862-rp"

  on_macos do
    on_arm do
      url "https://download.514.ax/stable/0.5.1862-rp/aarch64-apple-darwin/ax.tar.gz"
      sha256 "c4f59d9448b59b3edce631c0a9d1d053b488e065d284078cf025cac3c10f3cca"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1862-rp/x86_64-apple-darwin/ax.tar.gz"
      sha256 "2d8d1bde98cc31b24e86749f91e7637d23332768dd8e681530ce50dbcbe79b3e"
    end
  end

  on_linux do
    on_arm do
      url "https://download.514.ax/stable/0.5.1862-rp/aarch64-unknown-linux-gnu/ax.tar.gz"
      sha256 "405c580dfcdc8371161ff47837f8649de58d9e1337a4aab18499a3c28cfb8e76"
    end

    on_intel do
      url "https://download.514.ax/stable/0.5.1862-rp/x86_64-unknown-linux-gnu/ax.tar.gz"
      sha256 "08f6df78959dfd399bc6eb6368303edad87e10941d88ceb4fefa28560a7ec11f"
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
